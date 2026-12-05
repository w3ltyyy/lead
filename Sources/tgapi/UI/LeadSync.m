#import "LeadMenu.h"
#import "Headers.h"
#import "../Headers.h"

// Settings shared by every client on the phone. Telegram, Turrit, Swiftgram and Nagram
// signed by one signer get the same app groups; Lead keeps one settings file there.
// A client writes it whenever its own Lead settings change, and takes it in when it
// comes to the foreground if another client wrote it later. The newest change wins.

NSString *LeadSharedSyncPath(void);

static NSString *const kSyncAppliedAtKey = @"LeadSyncAppliedAt"; // updatedAt of the file this client has
static NSString *const kSyncLastKey = @"LeadSyncLast";           // {source, date, received}
static BOOL sApplying = NO;
static NSDictionary *sLastWritten;
static BOOL sWriteScheduled = NO;

static NSString *LeadSyncFile(void) {
  NSString *folder = LeadSharedSyncPath();
  return folder ? [folder stringByAppendingPathComponent:@"settings.plist"] : nil;
}

BOOL LeadSettingsSyncAvailable(void) {
  return LeadSyncFile() != nil;
}

static NSString *LeadClientName(void) {
  NSDictionary *info = NSBundle.mainBundle.infoDictionary;
  return info[@"CFBundleDisplayName"] ?: info[@"CFBundleName"] ?: @"Telegram";
}

static NSString *LeadClientId(void) {
  return NSBundle.mainBundle.bundleIdentifier ?: @"telegram";
}

// Each client leaves a note in the shared folder, so the menu can say who it actually
// shares settings with: a signer that gives every app its own group shares nothing.
static void LeadSyncMarkPresent(void) {
  NSString *folder = [LeadSharedSyncPath() stringByAppendingPathComponent:@"clients"];
  if (!folder) return;
  [[NSFileManager defaultManager] createDirectoryAtPath:folder withIntermediateDirectories:YES attributes:nil error:nil];
  NSString *file = [folder stringByAppendingPathComponent:[LeadClientId() stringByAppendingPathExtension:@"plist"]];
  [@{ @"name" : LeadClientName(), @"seen" : @([NSDate date].timeIntervalSince1970) } writeToFile:file atomically:YES];
}

// Names of the other clients seen in the last 60 days.
static NSArray<NSString *> *LeadSyncOtherClients(void) {
  NSString *folder = [LeadSharedSyncPath() stringByAppendingPathComponent:@"clients"];
  if (!folder) return @[];
  NSMutableOrderedSet *names = [NSMutableOrderedSet orderedSet];
  double now = [NSDate date].timeIntervalSince1970;
  NSString *own = [LeadClientId() stringByAppendingPathExtension:@"plist"];
  for (NSString *entry in [[[NSFileManager defaultManager] contentsOfDirectoryAtPath:folder error:nil] sortedArrayUsingSelector:@selector(compare:)]) {
    if ([entry isEqualToString:own] || ![entry hasSuffix:@".plist"]) continue;
    NSDictionary *note = [NSDictionary dictionaryWithContentsOfFile:[folder stringByAppendingPathComponent:entry]];
    if (![note[@"name"] isKindOfClass:[NSString class]] || now - [note[@"seen"] doubleValue] > 60 * 86400) continue;
    [names addObject:note[@"name"]];
  }
  return names.array;
}

// What's shared: everything export carries, but the switch itself stays per client.
static NSDictionary *LeadSyncSnapshot(void) {
  NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
  NSMutableDictionary *values = [NSMutableDictionary dictionary];
  for (NSString *key in LeadTransferableKeys()) {
    if ([key isEqualToString:kSettingsSync] || [key isEqualToString:kLeadDiagnostics]) continue;
    id value = [defaults objectForKey:key];
    if (value && [NSPropertyListSerialization propertyList:value isValidForFormat:NSPropertyListBinaryFormat_v1_0]) values[key] = value;
  }
  return values;
}

static void LeadSyncWrite(void) {
  NSString *file = LeadSyncFile();
  if (!file || sApplying || ![[NSUserDefaults standardUserDefaults] boolForKey:kSettingsSync]) return;
  NSDictionary *snapshot = LeadSyncSnapshot();
  if ([snapshot isEqualToDictionary:sLastWritten ?: @{}]) return;
  // Nothing new for the others (a fresh launch doesn't know what it wrote last time):
  // rewriting would make every other client "receive" the same settings again.
  NSDictionary *current = [NSDictionary dictionaryWithContentsOfFile:file][@"values"];
  if ([current isKindOfClass:[NSDictionary class]] && [current isEqualToDictionary:snapshot]) {
    sLastWritten = snapshot;
    return;
  }
  double now = [NSDate date].timeIntervalSince1970;
  NSDictionary *payload = @{ @"values" : snapshot, @"updatedAt" : @(now), @"source" : LeadClientName(),
                             @"host" : LeadClientId() };
  if (![payload writeToFile:file atomically:YES]) return;
  sLastWritten = snapshot;
  NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
  sApplying = YES; // our own bookkeeping isn't a settings change
  [defaults setDouble:now forKey:kSyncAppliedAtKey];
  [defaults setObject:@{ @"source" : LeadClientName(), @"date" : @(now), @"received" : @NO } forKey:kSyncLastKey];
  sApplying = NO;
}

static void LeadSyncRead(void) {
  NSString *file = LeadSyncFile();
  NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
  if (!file || ![defaults boolForKey:kSettingsSync]) return;
  NSDictionary *payload = [NSDictionary dictionaryWithContentsOfFile:file];
  NSDictionary *values = payload[@"values"];
  double updatedAt = [payload[@"updatedAt"] doubleValue];
  if (![values isKindOfClass:[NSDictionary class]] || updatedAt <= [defaults doubleForKey:kSyncAppliedAtKey]) return;
  if ([payload[@"host"] isEqual:LeadClientId()]) return;
  NSSet *allowed = [NSSet setWithArray:LeadTransferableKeys()];
  __block BOOL changes = NO;
  [values enumerateKeysAndObjectsUsingBlock:^(NSString *key, id value, BOOL *stop) {
    if ([allowed containsObject:key] && ![key isEqualToString:kSettingsSync] && ![[defaults objectForKey:key] isEqual:value]) {
      changes = YES;
      *stop = YES;
    }
  }];
  if (!changes) {
    // Same settings as here already: note the file as seen, nothing to apply or announce.
    sApplying = YES;
    [defaults setDouble:updatedAt forKey:kSyncAppliedAtKey];
    sApplying = NO;
    sLastWritten = LeadSyncSnapshot();
    return;
  }
  sApplying = YES;
  [values enumerateKeysAndObjectsUsingBlock:^(NSString *key, id value, __unused BOOL *stop) {
    if ([allowed containsObject:key] && ![key isEqualToString:kSettingsSync]) [defaults setObject:value forKey:key];
  }];
  [defaults setDouble:updatedAt forKey:kSyncAppliedAtKey];
  NSString *source = [payload[@"source"] isKindOfClass:[NSString class]] ? payload[@"source"] : @"?";
  [defaults setObject:@{ @"source" : source, @"date" : @(updatedAt), @"received" : @YES } forKey:kSyncLastKey];
  sLastWritten = LeadSyncSnapshot();
  sApplying = NO;
  // Some switches are read at launch: the menu offers a restart, as after an import.
  LeadNotifySettingsChanged();
}

void LeadSettingsSyncNow(void) {
  LeadSyncRead();
  LeadSyncWrite();
}

NSString *LeadSettingsSyncStatus(void) {
  if (!LeadSettingsSyncAvailable()) return LeadL(@"UI_SYNC_UNAVAILABLE");
  NSArray *others = LeadSyncOtherClients();
  if (!others.count) return LeadL(@"UI_SYNC_ALONE");
  NSDictionary *last = [[NSUserDefaults standardUserDefaults] dictionaryForKey:kSyncLastKey];
  if (![last[@"received"] boolValue] || !last[@"date"]) {
    return [NSString stringWithFormat:LeadL(@"UI_SYNC_WITH"), [others componentsJoinedByString:@", "]];
  }
  NSDate *date = [NSDate dateWithTimeIntervalSince1970:[last[@"date"] doubleValue]];
  NSRelativeDateTimeFormatter *formatter = [NSRelativeDateTimeFormatter new];
  NSString *language = [[NSUserDefaults standardUserDefaults] stringForKey:@"LeadLanguage"] ?: @"en";
  formatter.locale = [NSLocale localeWithLocaleIdentifier:language];
  NSString *when = [formatter localizedStringForDate:date relativeToDate:[NSDate date]];
  return [NSString stringWithFormat:LeadL(@"UI_SYNC_FROM"), last[@"source"], when];
}

void LeadSettingsSyncStart(void) {
  if (!LeadSettingsSyncAvailable()) return;
  LeadSyncMarkPresent();
  NSNotificationCenter *center = [NSNotificationCenter defaultCenter];
  // Any defaults change: Lead's settings change through several paths (switches, the
  // profile eye, exclusions, import), and Telegram writes its own keys too. A short
  // pause, then the snapshot decides whether anything Lead shares changed.
  //
  // No observer queue here. This notification is posted on whatever thread wrote the
  // defaults, and with queue:mainQueue that thread waits until the block has run on the
  // main thread. Telegram writes defaults from its Postbox queue while the main thread
  // sits in a sync call on that same queue at launch: both wait forever, a black screen.
  void (^scheduleWrite)(void) = ^{
    if (sApplying || sWriteScheduled) return;
    sWriteScheduled = YES;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
      sWriteScheduled = NO;
      LeadSyncWrite();
    });
  };
  [center addObserverForName:NSUserDefaultsDidChangeNotification object:nil queue:nil usingBlock:^(__unused NSNotification *note) {
    // On the main thread right away, so sApplying still covers Lead's own writes.
    if ([NSThread isMainThread]) {
      scheduleWrite();
    } else {
      dispatch_async(dispatch_get_main_queue(), scheduleWrite);
    }
  }];
  [center addObserverForName:@"UIApplicationDidBecomeActiveNotification" object:nil queue:nil usingBlock:^(__unused NSNotification *note) {
    dispatch_async(dispatch_get_main_queue(), ^{
      LeadSyncRead();
    });
  }];
  dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
    LeadSettingsSyncNow();
  });
}

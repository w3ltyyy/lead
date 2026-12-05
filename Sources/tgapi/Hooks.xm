#import "Headers.h"
#include <zlib.h>

// Forward declaration — defined later in this file, used inside hooked_block
static NSData *neutralizePayload(NSData *data, BOOL antiRevoke,
                                 BOOL antiSelfDestruct, BOOL antiAutoDelete);
static NSData *stripIosRestrictionRules(NSData *data);

#define kChannelsReadHistory -871347913

static BOOL LeadComputeIsNotificationExtensionProcess(void) {
  NSBundle *bundle = [NSBundle mainBundle];
  NSString *bundleId = bundle.bundleIdentifier ?: @"";
  NSString *processName = [NSProcessInfo processInfo].processName ?: @"";
  NSString *executableName = bundle.executablePath.lastPathComponent ?: @"";
  NSDictionary *extensionInfo = bundle.infoDictionary[@"NSExtension"];
  NSString *extensionPoint = extensionInfo[@"NSExtensionPointIdentifier"] ?: @"";

  NSString *identity =
      [[NSString stringWithFormat:@"%@ %@ %@ %@", bundleId, processName,
                                    executableName, extensionPoint]
          lowercaseString];

  return [identity containsString:@"notificationservice"] ||
         [identity containsString:@"notificationcontent"] ||
         [identity containsString:@"com.apple.usernotifications.service"];
}

// The one extension that stores messages: NotificationService polls getDifference
// into the shared database while the app is suspended.
static BOOL LeadIsNotificationServiceProcess(void) {
  NSBundle *bundle = [NSBundle mainBundle];
  NSString *point = bundle.infoDictionary[@"NSExtension"][@"NSExtensionPointIdentifier"] ?: @"";
  return [point isEqualToString:@"com.apple.usernotifications.service"];
}

// Called on every request and every incoming message — compute once.
static BOOL LeadIsNotificationExtensionProcess(void) {
  static BOOL result;
  static dispatch_once_t onceToken;
  dispatch_once(&onceToken, ^{
    result = LeadComputeIsNotificationExtensionProcess();
  });
  return result;
}

// Read receipts Lead itself re-sends for "Read on reply" carry this metadata,
// so the Ghost handlers let them through instead of blocking them again.
static NSString *const kLeadReadOnReplyMarker = @"LeadReadOnReply";

// Requests seen by the MtProtoKit hooks. Telegram's Rust engine (Debug menu)
// bypasses MtProtoKit entirely; zero traffic after launch means Lead is blind.
static long long sLeadNetworkRequests = 0;
static CFAbsoluteTime sLeadLoadTime = 0;

extern "C" long long LeadNetworkHookActivity(void) {
  return sLeadNetworkRequests;
}

// First line of a shared diagnostics log: versions and the switches that matter.
extern "C" NSString *LeadSideloadFixSummary(void);

extern "C" NSString *LeadDiagStateLine(void) {
  NSUserDefaults *d = [NSUserDefaults standardUserDefaults];
  NSDictionary *info = NSBundle.mainBundle.infoDictionary;
  return [NSString stringWithFormat:@"STATE tg=%@(%@) ios=%@ requests=%lld uptime=%.0fs saveProtected=%d antiSelfDestruct=%d antiRevoke=%d antiEdit=%d",
      info[@"CFBundleShortVersionString"], info[@"CFBundleVersion"], UIDevice.currentDevice.systemVersion,
      sLeadNetworkRequests, CFAbsoluteTimeGetCurrent() - sLeadLoadTime,
      [d boolForKey:kDisableForwardRestriction], [d boolForKey:kAntiSelfDestruct], [d boolForKey:kAntiRevoke], [d boolForKey:kAntiEdit]];
}

// Second line of a shared log: the signature and the app group fix (SideloadFix.m).
extern "C" NSString *LeadDiagSignLine(void) {
  NSArray *plugins = [[NSFileManager defaultManager] contentsOfDirectoryAtPath:NSBundle.mainBundle.builtInPlugInsPath error:nil] ?: @[];
  NSString *nse = @"none";
  for (NSString *plugin in plugins) {
    if (![plugin.lowercaseString containsString:@"notificationservice"]) continue;
    // Is Lead (or any dylib) wired into the extension's own binary?
    NSString *appex = [NSBundle.mainBundle.builtInPlugInsPath stringByAppendingPathComponent:plugin];
    NSBundle *bundle = [NSBundle bundleWithPath:appex];
    NSData *binary = bundle.executablePath ? [NSData dataWithContentsOfFile:bundle.executablePath options:NSDataReadingMappedIfSafe error:nil] : nil;
    NSRange head = NSMakeRange(0, MIN(binary.length, (NSUInteger)(1 << 20)));
    BOOL hasLead = binary && ([binary rangeOfData:[@"Lead.dylib" dataUsingEncoding:NSUTF8StringEncoding] options:0 range:head].location != NSNotFound ||
                              [binary rangeOfData:[@"lead.dylib" dataUsingEncoding:NSUTF8StringEncoding] options:0 range:head].location != NSNotFound);
    // The extension's own entitlements sit as an XML plist in its code signature.
    NSString *nseGroups = @"?";
    NSData *open = [@"<?xml" dataUsingEncoding:NSUTF8StringEncoding];
    NSData *close = [@"</plist>" dataUsingEncoding:NSUTF8StringEncoding];
    NSRange search = NSMakeRange(0, binary.length);
    while (binary && search.length > 0) {
      NSRange start = [binary rangeOfData:open options:0 range:search];
      if (start.location == NSNotFound) break;
      NSRange end = [binary rangeOfData:close options:0 range:NSMakeRange(start.location, binary.length - start.location)];
      if (end.location == NSNotFound) break;
      NSData *xml = [binary subdataWithRange:NSMakeRange(start.location, NSMaxRange(end) - start.location)];
      NSDictionary *plist = [NSPropertyListSerialization propertyListWithData:xml options:0 format:NULL error:nil];
      if ([plist isKindOfClass:[NSDictionary class]] &&
          (plist[@"application-identifier"] || plist[@"com.apple.application-identifier"] ||
           plist[@"keychain-access-groups"] || plist[@"com.apple.security.application-groups"])) {
        id groups = plist[@"com.apple.security.application-groups"];
        nseGroups = [groups isKindOfClass:[NSArray class]] ? [groups componentsJoinedByString:@","] : @"";
        break;
      }
      search = NSMakeRange(NSMaxRange(end), binary.length - NSMaxRange(end));
    }
    nse = [NSString stringWithFormat:@"%@ leadInjected=%d nseGroups=[%@]", plugin, hasLead, nseGroups];
  }
  return [NSString stringWithFormat:@"%@ nse=%@", LeadSideloadFixSummary(), nse];
}

extern "C" double LeadTweakUptime(void) {
  return sLeadLoadTime > 0 ? CFAbsoluteTimeGetCurrent() - sLeadLoadTime : 0;
}

// Is Lead wired into the notification service extension's binary? -1: no such extension.
extern "C" NSInteger LeadExtensionInjected(void) {
  NSString *plugins = NSBundle.mainBundle.builtInPlugInsPath;
  for (NSString *plugin in [[NSFileManager defaultManager] contentsOfDirectoryAtPath:plugins error:nil] ?: @[]) {
    if (![plugin.lowercaseString containsString:@"notificationservice"]) continue;
    NSBundle *bundle = [NSBundle bundleWithPath:[plugins stringByAppendingPathComponent:plugin]];
    NSData *binary = bundle.executablePath ? [NSData dataWithContentsOfFile:bundle.executablePath options:NSDataReadingMappedIfSafe error:nil] : nil;
    NSRange head = NSMakeRange(0, MIN(binary.length, (NSUInteger)(1 << 20)));
    return binary && ([binary rangeOfData:[@"Lead.dylib" dataUsingEncoding:NSUTF8StringEncoding] options:0 range:head].location != NSNotFound ||
                      [binary rangeOfData:[@"lead.dylib" dataUsingEncoding:NSUTF8StringEncoding] options:0 range:head].location != NSNotFound);
  }
  return -1;
}

static BOOL LeadIsSendFunction(int32_t functionID) {
  return functionID == kMessagesSendMessage || functionID == kMessagesSendMedia ||
         functionID == kMessagesSendMultiMedia || functionID == kMessagesSendInlineBotResult ||
         functionID == kMessagesForwardMessages;
}

// Biggest payload the notification service extension will patch: it runs under a
// tight memory limit, and going over it means the server's "You have a new message".
static const NSUInteger kLeadExtensionPatchLimit = 2 << 20;

static __weak id sLeadRequestService;

// Telegram's Rust engine factory declines whenever MTApiEnvironment has datacenter
// address overrides, and the network then stays on MtProtoKit, which Lead hooks.
// This dictionary is how that check sees "one more entry": its count says so, while
// lookups and enumeration only ever give the real overrides. MtProtoKit looks up
// overrides by datacenter id and enumerates them once to seed its address list, so
// nothing reaches its list of datacenters or the keychain.
@interface LeadEngineGuardOverrides : NSDictionary
@property (nonatomic, copy, readonly) NSDictionary *base;
- (instancetype)initWithBase:(NSDictionary *)base;
@end

@implementation LeadEngineGuardOverrides
- (instancetype)initWithBase:(NSDictionary *)base {
  self = [super init];
  if (self) _base = [base copy] ?: @{};
  return self;
}
- (NSUInteger)count {
  return _base.count + 1;
}
- (id)objectForKey:(id)key {
  return [_base objectForKey:key];
}
- (NSEnumerator *)keyEnumerator {
  return [_base keyEnumerator];
}
- (NSUInteger)countByEnumeratingWithState:(NSFastEnumerationState *)state objects:(id __unsafe_unretained [])buffer count:(NSUInteger)len {
  return [_base countByEnumeratingWithState:state objects:buffer count:len];
}
- (void)enumerateKeysAndObjectsWithOptions:(NSEnumerationOptions)opts usingBlock:(void (NS_NOESCAPE ^)(id, id, BOOL *))block {
  [_base enumerateKeysAndObjectsWithOptions:opts usingBlock:block];
}
- (void)enumerateKeysAndObjectsUsingBlock:(void (NS_NOESCAPE ^)(id, id, BOOL *))block {
  [_base enumerateKeysAndObjectsUsingBlock:block];
}
// Bulk readers size their buffers from -count: fill the extra slot instead of leaving garbage.
- (void)getObjects:(id __unsafe_unretained [])objects andKeys:(id __unsafe_unretained [])keys count:(NSUInteger)count {
  NSUInteger i = 0;
  for (id key in _base) {
    if (i >= count) return;
    if (objects) objects[i] = _base[key];
    if (keys) keys[i] = key;
    i++;
  }
  for (; i < count; i++) {
    if (objects) objects[i] = (id)kCFNull;
    if (keys) keys[i] = (id)kCFNull;
  }
}
- (id)copyWithZone:(NSZone *)zone {
  return self;
}
- (id)mutableCopyWithZone:(NSZone *)zone {
  return [_base mutableCopy];
}
@end

static char kLeadOverridesCacheKey;

// What's in the notification extension too (see %ctor). While the app is suspended
// that extension is who stores new messages: unpatched, they reach the database with
// their timers, noforwards flags and deletions already applied, and the app can't
// undo that when it opens. Only responses are patched there; it sends nothing of its
// own that Ghost Mode would need to stop.
%group NetworkHooks

%hook MTApiEnvironment
- (NSDictionary *)datacenterAddressOverrides {
  NSDictionary *overrides = %orig;
  BOOL isGuard = [overrides isKindOfClass:[LeadEngineGuardOverrides class]];
  if (![[NSUserDefaults standardUserDefaults] boolForKey:kKeepMtProtoKit]) {
    return isGuard ? ((LeadEngineGuardOverrides *)overrides).base : overrides;
  }
  if (isGuard) return overrides;
  // Read on every connection: answer from a cache while the real value is the same.
  LeadEngineGuardOverrides *cached = objc_getAssociatedObject(self, &kLeadOverridesCacheKey);
  if (cached && (cached.base == overrides || [cached.base isEqualToDictionary:overrides ?: @{}])) {
    return cached;
  }
  LeadEngineGuardOverrides *guard = [[LeadEngineGuardOverrides alloc] initWithBase:overrides];
  objc_setAssociatedObject(self, &kLeadOverridesCacheKey, guard, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
  return guard;
}

- (id)initWithDeviceModelName:(NSString *)deviceModelName {
  NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
  NSString *custom = [defaults boolForKey:kFakeDeviceEnabled] ? [defaults stringForKey:kFakeDeviceName] : nil;
  return %orig(custom.length ? custom : deviceModelName);
}
%end

%hook MTRequest
%property(nonatomic, strong) NSData *fakeData;
%property(nonatomic, strong) NSData *fakePayload;
%property(nonatomic, strong) NSNumber *functionID;

- (void)setPayload:(NSData *)payload
          metadata:(id)metadata
     shortMetadata:(id)shortMetadata
    responseParser:(id (^)(NSData *))responseParser {

  if (!payload || payload.length < 4 || [metadata isEqual:kLeadReadOnReplyMarker]) {
    %orig(payload, metadata, shortMetadata, responseParser);
    return;
  }

  // Extract Function id
  int32_t functionID;
  [payload getBytes:&functionID length:4];
  self.functionID = [NSNumber numberWithInt:functionID];

  id (^hooked_block)(NSData *) = ^(NSData *inputData) {
    // File chunks hold nothing to patch; don't copy and scan up to 1 MB per part.
    BOOL inExtension = LeadIsNotificationExtensionProcess();
    if (functionID == kUploadGetFile || functionID == kUploadGetCdnFile ||
        (inExtension && inputData.length > kLeadExtensionPatchLimit)) {
      return responseParser(inputData);
    }

    NSNumber *functionIDNumber = [NSNumber numberWithUnsignedInt:functionID];
    NSData *parsed =
        [TLParser handleResponse:inputData functionID:functionIDNumber];
    NSData *toUse = parsed ?: inputData;

    // Strip noforwards from request responses (messages.getHistory, etc.)
    // so the save/forward button appears for newly fetched restricted messages.
    //
    // Also patch anti-revoke/anti-self-destruct here, not just in
    // MTProto.parseMessage: below. Channels/supergroups catch up via the
    // channels.getDifference RPC (response constructor
    // updates.channelDifference, which embeds updateDeleteChannelMessages in
    // other_updates) far more often than 1:1 chats do, since their update
    // volume causes more pts gaps after backgrounding. That RPC response
    // arrives here, not through the live parseMessage: hook, so without this
    // the deletion goes through unpatched — this was why anti-revoke appeared
    // to only work in private chats and not in groups/channels.
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    BOOL antiRevoke = [defaults boolForKey:kAntiRevoke];
    BOOL antiSelfDestruct = [defaults boolForKey:kAntiSelfDestruct];
    BOOL antiAutoDelete = [defaults boolForKey:kAntiAutoDelete];
    if (antiRevoke || antiSelfDestruct || antiAutoDelete ||
        [defaults boolForKey:kDisableForwardRestriction]) {
      NSData *cleared = neutralizePayload(toUse, antiRevoke, antiSelfDestruct, antiAutoDelete);
      if (cleared)
        toUse = cleared;
    }
    if ([defaults boolForKey:kShowIosRestricted]) {
      NSData *unrestricted = stripIosRestrictionRules(toUse);
      if (unrestricted)
        toUse = unrestricted;
    }

    if (inExtension && toUse != inputData) {
      [TLParser bridgeNotePatched];
    }
    id result = responseParser(toUse);
    if ([TLParser diagEnabled]) {
      [TLParser diagResponse:functionID inLength:(NSInteger)inputData.length patched:toUse != inputData result:result];
    }
    return result;
  };

  if (LeadIsNotificationExtensionProcess()) {
    %orig(payload, metadata, shortMetadata, responseParser ? hooked_block : responseParser);
    return;
  }

  switch (functionID) {
  case kAccountUpdateOnlineStatus:
    handleOnlineStatus(self, payload);
    break;
  case kMessagesSetTypingAction:
    handleSetTyping(self, payload);
    break;
  case kMessagesReadHistory:
    handleMessageReadReceipt(self, payload);
    break;
  case kMessagesReadDiscussion:
    handleDiscussionReadReceipt(self, payload);
    break;
  case kStoriesReadStories:
    handleStoriesReadReceipt(self, payload);
    break;
  case kStoriesIncrementViews:
    handleStoriesIncrementViews(self, payload);
    break;
  case kMessagesReadEncryptedHistory:
    handleEncryptedReadReceipt(self, payload);
    break;
  case kMessagesSetEncryptedTyping:
    handleEncryptedTyping(self, payload);
    break;
  case kGetSponsoredMessages:
  case kGetSponsoredMessagesLegacy:
    handleGetSponsoredMessages(self, payload);
    break;
  case kGetSponsoredPeers:
    handleGetSponsoredPeers(self, payload);
    break;
  case kChannelsReadHistory:
    handleChannelsReadReceipt(self, payload);
    break;
  case kSendScreenshotNotification:
    handleSendScreenshotNotification(self, payload);
    break;
  case kMessagesReadMessageContents:
    handleReadMessageContents(self, payload);
    break;
  case kChannelsReadMessageContents:
    handleChannelsReadMessageContents(self, payload);
    break;
  case kMessagesForwardMessages:
    handleForwardMessages(self, payload);
    break;
  case kMessagesDeleteMessages:
  case kChannelsDeleteMessages:
    handleOwnDeletion(payload);
    break;
  case kMessagesSendMedia:
    if ([[NSUserDefaults standardUserDefaults]
            boolForKey:kVideoToVoicePreviewEnabled]) {
      NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
      NSNumber *duration =
          [defaults objectForKey:kVideoToVoiceLastDuration];
      NSData *voicePayload =
          [TLParser transformVideoToVoiceSendMedia:payload duration:duration];
      if (voicePayload) {
        self.fakePayload = voicePayload;
        [defaults setBool:NO forKey:kVideoToVoicePreviewEnabled];
        [defaults removeObjectForKey:kVideoToVoiceLastDuration];
        [defaults synchronize];
        dispatch_async(dispatch_get_main_queue(), ^{
          [[NSNotificationCenter defaultCenter]
              postNotificationName:@"LeadVideoToVoiceDidFinishSend"
                            object:nil];
        });
      }
    } else if ([[NSUserDefaults standardUserDefaults] boolForKey:kSendAsVoice]) {
      NSData *voicePayload = [TLParser transformAudioToVoiceSendMedia:payload];
      if (voicePayload) {
        self.fakePayload = voicePayload;
      }
    }
    break;
  case kMessagesGetDocumentByHash:
    // A hash hit makes Telegram resend the existing document instead of uploading,
    // which skips the sendMedia rewrite above — force a fresh upload.
    if ([[NSUserDefaults standardUserDefaults]
            boolForKey:kVideoToVoicePreviewEnabled] ||
        [[NSUserDefaults standardUserDefaults] boolForKey:kSendAsVoice]) {
      NSMutableData *emptyDocument = [NSMutableData data];
      int32_t constructor = 922273905; // documentEmpty#36f8c871
      int64_t documentId = 0;
      [emptyDocument appendBytes:&constructor length:sizeof(constructor)];
      [emptyDocument appendBytes:&documentId length:sizeof(documentId)];
      self.fakeData = emptyDocument;
    }
    break;
  default:
    break;
  }

  if (self.fakePayload) {
    payload = self.fakePayload;
  }

  %orig(payload, metadata, shortMetadata, responseParser ? hooked_block : responseParser);
}

%end

        // Manager which handles requests
        %hook MTRequestMessageService

    - (void)addRequest : (MTRequest *)request {
  if (LeadIsNotificationExtensionProcess()) {
    %orig;
    return;
  }

  sLeadNetworkRequests++;
  // File transfers have services of their own, on other data centers, and those can't
  // take account calls. Online status comes only from the account in use.
  int32_t requestFunction = request.functionID.intValue;
  if (requestFunction == kAccountUpdateOnlineStatus || (requestFunction == kUpdatesGetDifference && !sLeadRequestService)) {
    sLeadRequestService = self;
  }

  // Read on reply: a send into a chat releases the read receipts Ghost Mode held for it.
  if (!request.fakeData && LeadIsSendFunction(request.functionID.intValue) &&
      [[NSUserDefaults standardUserDefaults] boolForKey:kGhostReadOnReply]) {
    for (NSData *readPayload in LeadTakePendingReads(LeadSendTargetPeerKeys(request.payload))) {
      MTRequest *read = [[%c(MTRequest) alloc] init];
      [read setPayload:readPayload
              metadata:kLeadReadOnReplyMarker
         shortMetadata:kLeadReadOnReplyMarker
        responseParser:^id(NSData *data) {
          return data ?: [NSData data];
        }];
      read.completed = ^(__unused id result, __unused MTRequestResponseInfo *info, __unused MTRpcError *error) {};
      %orig(read);
    }
  }

  if (request.fakeData) {
    @try {
      if (request.completed) {
        NSTimeInterval currentTime = [[NSDate date] timeIntervalSince1970];

        MTRequestResponseInfo *info = [[%c(MTRequestResponseInfo)
            alloc] initWithNetworkType:1 timestamp:currentTime duration:0.045];

        id result = request.responseParser(request.fakeData);
        request.completed(result, info, nil);
      }
    } @catch (NSException *exception) {
      customLog2(@"Exception in MTRequestMessageService hook: %@", exception);
    }
    return;
  }
  %orig;
}

%end

        // ============================================================
        // Screenshot Protection Bypass
        // Telegram overlays a hidden UITextField with secureTextEntry=YES
        // which causes iOS to black out the screen during screenshots.
        // We hook setSecureTextEntry: and _setSecureContents: to prevent this.
        // Only plain UITextFields are Telegram's protection trick: password and
        // passcode fields are TextFieldNodeView, and must keep hiding their text.
        // ============================================================

        %hook UITextField

    - (void)setSecureTextEntry : (BOOL)enabled {
  if (enabled && [self class] == [UITextField class] &&
      [[NSUserDefaults standardUserDefaults]
          boolForKey:kDisableScreenshotNotification]) {
    %orig(NO);
    return;
  }
  %orig;
}

%end

        %hook UIView

    // iOS 16+ uses _setSecureContents: instead of UITextField trick
    - (void)_setSecureContents : (BOOL)secure {
  if ([[NSUserDefaults standardUserDefaults]
          boolForKey:kDisableScreenshotNotification]) {
    return; // noop — allow screenshots
  }
  %orig;
}

%end

// ============================================================
// Anti-Revoke: keep messages the server says were deleted.
// The ids inside the update are zeroed: Telegram processes "delete
// [0,0,...]", which matches nothing, and pts/layout stay intact.
//
// updateDeleteMessages#a20db0e5        -1576161051
// updateDeleteChannelMessages#c32d5b12 -1020437742
// ============================================================

#define kUpdateDeleteMessages -1576161051
#define kUpdateDeleteChannelMessages -1020437742

#define kVectorConstructor 481674261

// gzip_packed#3072cfa1 — Telegram wraps large updates in gzip to save bandwidth
#define kGzipPackedCtor ((int32_t)0x3072CFA1)

    // ============================================================
    // decompressGzip — inflate a raw gzip/zlib byte stream.
    // Returns decompressed NSData, or nil on failure.
    // ============================================================

    // Zeroes the ids that should survive: all of them with Anti-Revoke, otherwise
    // only messages known to carry a timer (a sender's ordinary deletion is not
    // Anti-Self-Destruct's or Anti-Auto-Delete's business). channelId 0 = no channel.
    static BOOL LeadKeepDeletedIds(uint8_t *ids, int32_t count, int64_t channelId, BOOL antiRevoke) {
  NSMutableArray *kept = [NSMutableArray array];
  // Chats the user excluded from Anti-Revoke: let their deletions through
  // (timer-based ones are still kept by Anti-Self-Destruct / Anti-Auto-Delete).
  // Channels are stored as bare ids, basic groups and private chats as "g…"/"u…".
  // updateDeleteMessages carries no chat, so those are matched per message through
  // the chat Lead saw it in; an id it never saw stays kept.
  NSArray *excludedPeers = nil;
  // Anti-Revoke can be limited to private chats / groups / channels.
  BOOL scoped = antiRevoke && ![TLParser antiRevokeCoversAllChats];
  if (antiRevoke) {
    NSArray *excluded = [[NSUserDefaults standardUserDefaults] arrayForKey:kAntiRevokeExcludedChannels];
    if (channelId != 0) {
      if ([excluded containsObject:[NSString stringWithFormat:@"%lld", channelId]])
        antiRevoke = NO;
    } else {
      NSMutableArray *peers = [NSMutableArray array];
      for (id item in excluded)
        if ([item isKindOfClass:[NSString class]] && ([item hasPrefix:@"g"] || [item hasPrefix:@"u"]))
          [peers addObject:item];
      excludedPeers = peers;
    }
  }
  for (int32_t k = 0; k < count; k++) {
    int32_t messageId = 0;
    memcpy(&messageId, ids + k * 4, 4);
    if (messageId == 0)
      continue;
    BOOL revoke = antiRevoke;
    if (revoke && excludedPeers.count) {
      NSString *peer = [TLParser peerTagForGlobalId:messageId];
      if (peer && [excludedPeers containsObject:peer])
        revoke = NO;
    }
    if (revoke && scoped && ![TLParser antiRevokeKeepsMessage:messageId channelId:channelId])
      revoke = NO;
    BOOL keep = revoke || (channelId != 0
                                   ? [TLParser isMessageSelfDestructing:@(messageId) channelId:channelId]
                                   : [TLParser isMessageSelfDestructing:@(messageId)]);
    if (!keep)
      continue;
    if (channelId != 0) {
      [TLParser addDeletedId:messageId channelId:channelId];
    } else {
      [TLParser addDeletedId:messageId];
    }
    [kept addObject:@(messageId)];
    memset(ids + k * 4, 0, 4);
  }
  if (kept.count == 0)
    return NO;
  dispatch_async(dispatch_get_main_queue(), ^{
    [[NSNotificationCenter defaultCenter]
        postNotificationName:@"LeadMessageDeletedRealtime"
                      object:nil
                    userInfo:@{@"ids" : kept}];
  });
  return YES;
}

// ============================================================
// Anti-Revoke for deletions that come as a push. While the app is suspended or
// closed, Telegram's notification service extension gets loc-key MESSAGE_DELETED
// and deletes the messages (and their media) straight from the database, without
// any update passing through MtProtoKit. The extension reads the decrypted push
// with JSONSerialization; for the ids Lead keeps, the loc-key is swapped for one
// Telegram doesn't know, so it takes its "no action" branch (empty content, nothing
// deleted), and the ids go to the app as deleted, like an updateDeleteMessages.
// Telegram/NotificationService/Sources/NotificationService.swift, case "MESSAGE_DELETED".
// ============================================================
static id (*sOrigJSONObject)(id, SEL, NSData *, NSJSONReadingOptions, NSError **);

static BOOL LeadKeepDeletedIds(uint8_t *ids, int32_t count, int64_t channelId, BOOL antiRevoke);

static NSString *LeadPushString(NSDictionary *payload, NSString *key) {
  id value = payload[key];
  if ([value isKindOfClass:[NSString class]]) return value;
  if ([value isKindOfClass:[NSNumber class]]) return [value stringValue];
  return nil;
}

static NSDictionary *LeadKeepPushDeletion(NSDictionary *payload) {
  NSString *fromId = LeadPushString(payload, @"from_id");
  NSString *chatId = LeadPushString(payload, @"chat_id");
  NSString *channelIdString = LeadPushString(payload, @"channel_id");
  // Same peer order as Telegram; secret chats (encryption_id) aren't Lead's.
  NSString *tag = nil, *scopeKey = nil;
  int64_t channelId = 0;
  if (fromId.longLongValue) {
    tag = [@"u" stringByAppendingString:fromId];
    scopeKey = kAntiRevokePrivate;
  } else if (chatId.longLongValue) {
    tag = [@"g" stringByAppendingString:chatId];
    scopeKey = kAntiRevokeGroups;
  } else if (channelIdString.longLongValue) {
    channelId = channelIdString.longLongValue;
    tag = channelIdString;
  } else {
    return nil;
  }

  NSMutableArray<NSNumber *> *ids = [NSMutableArray array];
  NSString *single = LeadPushString(payload, @"msg_id");
  if (single.intValue) {
    [ids addObject:@(single.intValue)];
  } else {
    for (NSString *part in [LeadPushString(payload, @"messages") componentsSeparatedByString:@","]) {
      if (part.intValue) [ids addObject:@(part.intValue)];
    }
  }
  if (!ids.count) return nil;

  NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
  BOOL antiRevoke = [defaults boolForKey:kAntiRevoke];
  if (antiRevoke && [[defaults arrayForKey:kAntiRevokeExcludedChannels] containsObject:tag]) antiRevoke = NO;
  if (antiRevoke) {
    // A channel id can be a supergroup or a channel: kept if either kind is.
    BOOL kindOn = scopeKey ? [defaults boolForKey:scopeKey]
                           : ([defaults boolForKey:kAntiRevokeGroups] || [defaults boolForKey:kAntiRevokeChannels]);
    if (!kindOn) antiRevoke = NO;
  }

  NSMutableData *buffer = [NSMutableData dataWithLength:ids.count * 4];
  int32_t *raw = (int32_t *)buffer.mutableBytes;
  for (NSUInteger k = 0; k < ids.count; k++) raw[k] = ids[k].intValue;
  // Records the kept ids (handed to the app) and zeroes them in the buffer.
  if (!LeadKeepDeletedIds((uint8_t *)raw, (int32_t)ids.count, channelId, antiRevoke)) return nil;

  NSMutableArray<NSString *> *rest = [NSMutableArray array];
  for (NSUInteger k = 0; k < ids.count; k++) {
    if (raw[k]) [rest addObject:[NSString stringWithFormat:@"%d", raw[k]]];
  }
  NSMutableDictionary *patched = [payload mutableCopy];
  if (rest.count) {
    // Only some are kept: Telegram deletes the rest as usual.
    [patched removeObjectForKey:@"msg_id"];
    patched[@"messages"] = [rest componentsJoinedByString:@","];
  } else {
    patched[@"loc-key"] = @"LEAD_KEPT_DELETED";
  }
  NSLog(@"[Lead] Kept %lu of %lu messages a push deleted", (unsigned long)(ids.count - rest.count), (unsigned long)ids.count);
  return patched;
}

static id LeadJSONObject(id self, SEL _cmd, NSData *data, NSJSONReadingOptions options, NSError **error) {
  id result = sOrigJSONObject(self, _cmd, data, options, error);
  if ([result isKindOfClass:[NSDictionary class]] &&
      [((NSDictionary *)result)[@"loc-key"] isEqual:@"MESSAGE_DELETED"]) {
    @try {
      NSDictionary *patched = LeadKeepPushDeletion(result);
      if (patched) return patched;
    } @catch (NSException *e) {
      NSLog(@"[Lead] Push deletion guard failed: %@", e);
    }
  }
  return result;
}

static void LeadInstallDeletePushGuard(void) {
  Method method = class_getClassMethod([NSJSONSerialization class], @selector(JSONObjectWithData:options:error:));
  if (!method || sOrigJSONObject) return;
  sOrigJSONObject = (id (*)(id, SEL, NSData *, NSJSONReadingOptions, NSError **))method_setImplementation(method, (IMP)LeadJSONObject);
}

    static NSData *neutralizePayload(NSData *data, BOOL antiRevoke,
                                     BOOL antiSelfDestruct, BOOL antiAutoDelete) {
  if (!data || data.length < 8 || !(antiRevoke || antiSelfDestruct || antiAutoDelete))
    return nil;

  // Handle gzip_packed: Telegram compresses large updates to save bandwidth.
  // Decompress, patch inside, return the raw (uncompressed) data so MtProtoKit
  // can still parse it — it accepts raw TL objects regardless of prior
  // compression.
  {
    int32_t top4 = 0;
    memcpy(&top4, data.bytes, 4);
    if (top4 == kGzipPackedCtor && data.length >= 8) {
      const uint8_t *b = (const uint8_t *)data.bytes;
      uint32_t offset = 4;
      uint32_t gzipLen = 0;
      uint8_t first = b[offset];
      if (first < 0xFE) {
        gzipLen = first;
        offset += 1;
      } else if (first == 0xFE && data.length > offset + 3) {
        gzipLen = (uint32_t)b[offset + 1] | ((uint32_t)b[offset + 2] << 8) |
                  ((uint32_t)b[offset + 3] << 16);
        offset += 4;
      }
      if (gzipLen > 0 && offset + gzipLen <= data.length) {
        NSData *inner = decompressGzip(b + offset, gzipLen);
        NSData *patched = neutralizePayload(inner, antiRevoke,
                                            antiSelfDestruct, antiAutoDelete);
        // Return the raw decompressed+patched TL — MtProtoKit handles it fine
        return patched ? patched : nil;
      }
    }
  }

  if (data.length < 16)
    return nil;

  int32_t top_w = 0;
  memcpy(&top_w, data.bytes, 4);
  // DO NOT scan file blobs (upload.file, upload.cdnFile, etc.) to prevent false
  // positives in binary media.
  if (top_w == 157948117 || top_w == -242427324 || top_w == -1449145777 ||
      top_w == 568808380 || top_w == -290921362) {
    return nil;
  }

  BOOL modified = NO;
  NSMutableData *mData = [NSMutableData dataWithData:data];
  uint8_t *bytes = (uint8_t *)mData.mutableBytes;
  NSUInteger len = mData.length;

  for (NSUInteger i = 0; i + 8 <= len; i += 4) {
    int32_t w = 0;
    memcpy(&w, bytes + i, 4);

    // updateDeleteMessages: [ctor:4][vecCtor:4][count:4][ids…][pts:4][ptsCount:4]
    if (w == kUpdateDeleteMessages && i + 12 <= len) {
      int32_t vec = 0, count = 0;
      memcpy(&vec, bytes + i + 4, 4);
      memcpy(&count, bytes + i + 8, 4);
      if (vec == kVectorConstructor && count > 0 && count <= 65536 &&
          i + 12 + (NSUInteger)count * 4 <= len &&
          LeadKeepDeletedIds(bytes + i + 12, count, 0, antiRevoke)) {
        modified = YES;
      }
    }
    // updateDeleteChannelMessages: [ctor:4][channelId:8][vecCtor:4][count:4][ids…][pts:4][ptsCount:4]
    else if (w == kUpdateDeleteChannelMessages && i + 20 <= len) {
      int32_t vec = 0, count = 0;
      int64_t channelId = 0;
      memcpy(&channelId, bytes + i + 4, 8);
      memcpy(&vec, bytes + i + 12, 4);
      memcpy(&count, bytes + i + 16, 4);
      if (vec == kVectorConstructor && count > 0 && count <= 65536 && channelId != 0 &&
          i + 20 + (NSUInteger)count * 4 <= len &&
          LeadKeepDeletedIds(bytes + i + 20, count, channelId, antiRevoke)) {
        modified = YES;
      }
    }
  }

  return modified ? mData : nil;
}

// ============================================================
// stripIosRestrictionRules — «Show App Store-blocked chats».
// Telegram marks some channels / users / messages with
// restrictionReason{platform:"ios", ...} (App Store Guideline 1.1); the
// same content opens on web / Android / desktop. Every client based on
// Telegram-iOS hides a peer or message when a rule's platform is "all" or
// "ios". Rewriting the first letter of an "ios…" platform string ("ios" →
// "xos") keeps the TL length and layout intact, so the object parses
// normally but the rule no longer targets this client. Rules for "all"
// platforms (legal takedowns) are untouched.
// Layout: [ctor:4][len:1][platform bytes][pad] [reason] [text]
// ============================================================
static NSData *stripIosRestrictionRules(NSData *data) {
  if (!data || data.length < 12)
    return nil;

  int32_t top4 = 0;
  memcpy(&top4, data.bytes, 4);
  if (top4 == kGzipPackedCtor) {
    const uint8_t *b = (const uint8_t *)data.bytes;
    uint32_t offset = 4;
    uint32_t gzipLen = 0;
    uint8_t first = b[offset];
    if (first < 0xFE) {
      gzipLen = first;
      offset += 1;
    } else if (first == 0xFE && data.length > offset + 3) {
      gzipLen = (uint32_t)b[offset + 1] | ((uint32_t)b[offset + 2] << 8) |
                ((uint32_t)b[offset + 3] << 16);
      offset += 4;
    }
    if (gzipLen > 0 && offset + gzipLen <= data.length) {
      NSData *inner = decompressGzip(b + offset, gzipLen);
      return inner ? stripIosRestrictionRules(inner) : nil;
    }
    return nil;
  }

  // Never touch file blobs (upload.file, upload.cdnFile, ...).
  if (top4 == 157948117 || top4 == -242427324 || top4 == -1449145777 ||
      top4 == 568808380 || top4 == -290921362) {
    return nil;
  }

  NSMutableData *mData = nil;
  const uint8_t *bytes = (const uint8_t *)data.bytes;
  NSUInteger len = data.length;
  for (NSUInteger i = 0; i + 8 <= len; i += 4) {
    int32_t w = 0;
    memcpy(&w, bytes + i, 4);
    if (w != kRestrictionReasonCtor)
      continue;
    uint8_t strLen = bytes[i + 4];
    if (strLen < 3 || strLen >= 0xFE || i + 5 + strLen > len)
      continue;
    if (bytes[i + 5] == 'i' && bytes[i + 6] == 'o' && bytes[i + 7] == 's') {
      if (!mData)
        mData = [NSMutableData dataWithData:data];
      ((uint8_t *)mData.mutableBytes)[i + 5] = 'x';
    }
  }
  return mData;
}

// ============================================================
// MTProto.parseMessage: receives raw TL bytes BEFORE the Swift
// API layer parses them into objects. This is the correct hook
// point for push updates (deleteMessages, editMessage, noforwards)
// because by the time MTIncomingMessage is created the body is
// already a pre-parsed ObjC/Swift object — not NSData.
// ============================================================
%hook MTProto

    - (id)parseMessage : (NSData *)data {
  BOOL inExtension = LeadIsNotificationExtensionProcess();
  if (inExtension && data.length > kLeadExtensionPatchLimit) {
    return %orig;
  }

  if (data && data.length >= 4) {
    int32_t ctor = 0;
    memcpy(&ctor, data.bytes, 4);
    // customLog2(@"[Lead] parseMessage: len=%lu ctor=0x%08X", (unsigned
    // long)data.length, (uint32_t)ctor);

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    BOOL antiRevoke = [defaults boolForKey:kAntiRevoke];
    BOOL antiSelfDestruct = [defaults boolForKey:kAntiSelfDestruct];
    BOOL antiAutoDelete = [defaults boolForKey:kAntiAutoDelete];
    BOOL modified = NO;

    if (antiRevoke || antiSelfDestruct || antiAutoDelete) {
      NSData *modifiedData = neutralizePayload(
          data, antiRevoke, antiSelfDestruct, antiAutoDelete);
      if (modifiedData) {
        data = modifiedData;
        modified = YES;
      }
    }

    // Live updates go through the same TLParser pass as RPC responses: TTL,
    // edit history, noforwards (a new message in a protected channel carries the
    // channel again, which re-locked it), stories, promo. Patching is in place
    // and reserializes byte-for-byte, so pts and sequence numbers are untouched.
    if ([TLParser wantsPatching]) {
      NSData *uncompressed = data;
      int32_t top4 = 0;
      memcpy(&top4, data.bytes, 4);
      if (top4 == kGzipPackedCtor && data.length >= 8) {
        const uint8_t *b = (const uint8_t *)data.bytes;
        uint32_t offset = 4;
        uint32_t gzipLen = 0;
        uint8_t first = b[offset];
        if (first < 0xFE) {
          gzipLen = first;
          offset += 1;
        } else if (first == 0xFE && data.length > offset + 3) {
          gzipLen = (uint32_t)b[offset + 1] | ((uint32_t)b[offset + 2] << 8) |
                    ((uint32_t)b[offset + 3] << 16);
          offset += 4;
        }
        if (gzipLen > 0 && offset + gzipLen <= data.length) {
          NSData *inner = decompressGzip(b + offset, gzipLen);
          if (inner)
            uncompressed = inner;
        }
      }

      NSData *strippedData =
          [NSClassFromString(@"TLParser") stripAntiSelfDestruct:uncompressed];
      if (strippedData) {
        customLog2(@"[Lead] parseMessage: PATCHED UPDATE PAYLOAD");
        if ([TLParser diagEnabled]) {
          [TLParser diagLog:[NSString stringWithFormat:@"UPDATE patched len=%lu", (unsigned long)uncompressed.length]];
        }
        data = strippedData;
        modified = YES;
      }
    }

    // Chats / users / messages arriving in live updates carry the same
    // restriction rules — patch them too, or the next update would hide the
    // channel again. Only a byte inside a string changes; lengths and pts
    // are untouched.
    if ([defaults boolForKey:kShowIosRestricted]) {
      NSData *unrestricted = stripIosRestrictionRules(data);
      if (unrestricted) {
        data = unrestricted;
        modified = YES;
      }
    }

    if (modified) {
      if (inExtension) {
        [TLParser bridgeNotePatched];
      }
      return %orig(data);
    }
  }
  return %orig;
}

%end

%end // NetworkHooks


// Sends a request of Lead's own through the connection Telegram already has, on the
// account that made the last request. NO when nothing has been sent yet.
extern "C" BOOL LeadSendRawRequest(NSData *payload, void (^done)(NSData *result, NSString *error)) {
  MTRequestMessageService *service = sLeadRequestService;
  if (!service) return NO;
  MTRequest *request = [[%c(MTRequest) alloc] init];
  [request setPayload:payload
             metadata:kLeadReadOnReplyMarker
        shortMetadata:kLeadReadOnReplyMarker
       responseParser:^id(NSData *data) {
         return data ?: [NSData data];
       }];
  request.completed = ^(id result, __unused MTRequestResponseInfo *info, MTRpcError *error) {
    NSData *data = [result isKindOfClass:[NSData class]] ? result : nil;
    NSString *message = error ? (error.errorDescription ?: @"ERROR") : nil;
    dispatch_async(dispatch_get_main_queue(), ^{
      if (done) done(data, message);
    });
  };
  [service addRequest:request];
  return YES;
}

    %ctor {
  BOOL inExtension = LeadIsNotificationExtensionProcess();
  if (inExtension && !LeadIsNotificationServiceProcess()) {
    return;
  }
  // Share, widget, Siri and broadcast extensions: Lead's settings don't reach them
  // (their defaults are their own), and they run under a tight memory limit.
  if (!inExtension && [[NSBundle mainBundle].bundlePath hasSuffix:@".appex"]) {
    return;
  }

  TLParser.sharedNotesPath = LeadSharedNotesPath();
  // With nothing to do in the extension, leave it exactly as Telegram built it.
  if (inExtension && ![TLParser bridgeLoadSettings]) {
    return;
  }

  sLeadLoadTime = CFAbsoluteTimeGetCurrent();
  %init(NetworkHooks);

  // Load persisted deleted-message IDs from UserDefaults into memory on launch.
  [TLParser loadPersistedIds];

  if (inExtension) {
    LeadInstallDeletePushGuard();
    return;
  }

  // The extension reads what the app last wrote, and hands back what it saw.
  void (^sync)(NSNotification *) = ^(__unused NSNotification *note) {
    [TLParser bridgeWriteSettings];
    [TLParser bridgeTakeHandoff];
  };
  NSNotificationCenter *center = [NSNotificationCenter defaultCenter];
  for (NSString *name in @[ @"LeadSettingsDidChangeNotification", @"UIApplicationDidBecomeActiveNotification",
                            @"UIApplicationDidEnterBackgroundNotification" ]) {
    // No observer queue: with queue:mainQueue a post from another thread waits for the main
    // thread, and if the main thread is waiting on that thread, both hang (see LeadSync.m).
    [center addObserverForName:name object:nil queue:nil usingBlock:^(NSNotification *note) {
      if ([NSThread isMainThread]) {
        sync(note);
      } else {
        dispatch_async(dispatch_get_main_queue(), ^{ sync(note); });
      }
    }];
  }
  dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
    sync(nil);
  });

  dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(20 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
    if ([TLParser diagEnabled]) {
      [TLParser diagLog:LeadDiagStateLine()];
      [TLParser diagLog:LeadDiagSignLine()];
    }
  });
}

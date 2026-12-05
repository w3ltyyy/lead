#import "LeadMenu.h"
#import "Headers.h"
#import <objc/message.h>

// Entries come from TLParser.messageLogEntries (Swift): dictionaries with
// kind ("deleted"/"edited"), peer ("u…"/"g…"/"c…"), chat ("private"/"group"/"channel",
// newer entries), id, text, old, date, name, username.
NSArray<NSDictionary *> *LeadMessageLogEntries(void) {
  Class parser = NSClassFromString(@"TLParser");
  SEL selector = NSSelectorFromString(@"messageLogEntries");
  if (![parser respondsToSelector:selector]) return @[];
  NSArray *entries = ((NSArray * (*)(id, SEL))objc_msgSend)(parser, selector);
  return [entries isKindOfClass:[NSArray class]] ? entries : @[];
}

// What a log entry's chat can be. Older entries have no "chat": a supergroup or
// channel Lead hasn't told apart counts as both, an entry with no chat as neither.
static NSArray<NSString *> *LeadLogChatKinds(NSDictionary *entry, NSMutableDictionary *cache) {
  NSString *chat = entry[@"chat"];
  if ([chat isKindOfClass:[NSString class]] && chat.length) return @[ chat ];
  NSString *peer = entry[@"peer"];
  if (![peer isKindOfClass:[NSString class]] || peer.length < 2) return @[];
  if ([peer hasPrefix:@"u"]) return @[ @"private" ];
  if ([peer hasPrefix:@"g"]) return @[ @"group" ];
  if (![peer hasPrefix:@"c"]) return @[];
  id known = cache[peer];
  if (!known) {
    Class parser = NSClassFromString(@"TLParser");
    SEL selector = NSSelectorFromString(@"chatKindForPeer:");
    NSString *kind = [parser respondsToSelector:selector] ? ((NSString * (*)(id, SEL, NSString *))objc_msgSend)(parser, selector, peer) : nil;
    known = [kind isKindOfClass:[NSString class]] ? kind : [NSNull null];
    cache[peer] = known;
  }
  return known == [NSNull null] ? @[ @"group", @"channel" ] : @[ known ];
}

static BOOL LeadLogMatches(NSDictionary *entry, NSString *query) {
  for (NSString *field in @[ @"name", @"username", @"text", @"old" ]) {
    NSString *value = entry[field];
    if ([value isKindOfClass:[NSString class]] && [value rangeOfString:query options:NSCaseInsensitiveSearch | NSDiacriticInsensitiveSearch].location != NSNotFound)
      return YES;
  }
  return NO;
}

@interface LeadMessageLogViewController () <UISearchResultsUpdating>
@property (nonatomic, strong) UISegmentedControl *segments;
@property (nonatomic, strong) UISegmentedControl *chatFilter; // all / private / groups / channels
@property (nonatomic, strong) UIView *header;
@property (nonatomic, strong) UISearchController *search;
@property (nonatomic, strong) NSArray<NSDictionary *> *entries;
@property (nonatomic, strong) UIView *emptyView;
@property (nonatomic, strong) UILabel *emptyTitle;
@property (nonatomic, strong) UILabel *emptyHint;
@end

@implementation LeadMessageLogViewController

- (instancetype)init {
  return [super initWithStyle:UITableViewStyleInsetGrouped];
}

- (void)viewDidLoad {
  [super viewDidLoad];
  self.title = LeadL(@"UI_MESSAGE_LOG");
  self.tableView.backgroundColor = UIColor.systemGroupedBackgroundColor;
  self.tableView.rowHeight = UITableViewAutomaticDimension;
  self.tableView.estimatedRowHeight = 72;
  [self.tableView registerClass:[LeadCell class] forCellReuseIdentifier:@"LeadCell"];

  self.segments = [[UISegmentedControl alloc] initWithItems:@[ LeadL(@"UI_LOG_DELETED"), LeadL(@"UI_LOG_EDITED"), LeadL(@"UI_LOG_PROFILES") ]];
  self.segments.selectedSegmentIndex = 0;
  [self.segments addTarget:self action:@selector(segmentChanged) forControlEvents:UIControlEventValueChanged];
  self.chatFilter = [[UISegmentedControl alloc] initWithItems:@[ LeadL(@"UI_SCOPE_ALL"), LeadL(@"UI_SCOPE_PRIVATE_SHORT"),
                                                                 LeadL(@"UI_SCOPE_GROUPS_SHORT"), LeadL(@"UI_SCOPE_CHANNELS_SHORT") ]];
  self.chatFilter.selectedSegmentIndex = 0;
  [self.chatFilter addTarget:self action:@selector(segmentChanged) forControlEvents:UIControlEventValueChanged];
  UIStackView *controls = [[UIStackView alloc] initWithArrangedSubviews:@[ self.segments, self.chatFilter ]];
  controls.axis = UILayoutConstraintAxisVertical;
  controls.spacing = 8;
  UIView *header = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 320, 92)];
  controls.translatesAutoresizingMaskIntoConstraints = NO;
  [header addSubview:controls];
  [NSLayoutConstraint activateConstraints:@[
    [controls.leadingAnchor constraintEqualToAnchor:header.layoutMarginsGuide.leadingAnchor],
    [controls.trailingAnchor constraintEqualToAnchor:header.layoutMarginsGuide.trailingAnchor],
    [controls.centerYAnchor constraintEqualToAnchor:header.centerYAnchor],
  ]];
  self.header = header;
  self.tableView.tableHeaderView = header;

  self.search = [[UISearchController alloc] initWithSearchResultsController:nil];
  self.search.searchResultsUpdater = self;
  self.search.obscuresBackgroundDuringPresentation = NO;
  self.search.searchBar.placeholder = LeadL(@"UI_SEARCH");
  self.navigationItem.searchController = self.search;
  self.navigationItem.hidesSearchBarWhenScrolling = NO;
  self.definesPresentationContext = YES;

  self.navigationItem.rightBarButtonItem =
      [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"trash"] style:UIBarButtonItemStylePlain target:self action:@selector(clearTapped)];
  self.emptyView = [self buildEmptyView];

  [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(reload) name:@"LeadMessageLogChanged" object:nil];
  [self reload];
}

- (void)dealloc {
  [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (NSString *)currentKind {
  return @[ @"deleted", @"edited", @"profile" ][MAX(0, MIN(2, self.segments.selectedSegmentIndex))];
}

- (NSString *)currentChatKind {
  // Profile changes are about people, so the chat filter doesn't apply there.
  if ([self.currentKind isEqualToString:@"profile"]) return nil;
  NSInteger index = self.chatFilter.selectedSegmentIndex;
  return index <= 0 ? nil : @[ @"private", @"group", @"channel" ][MIN(2, index - 1)];
}

- (void)updateSearchResultsForSearchController:(UISearchController *)searchController {
  [self reload];
}

- (void)reload {
  NSString *kind = self.currentKind;
  NSString *chatKind = self.currentChatKind;
  NSString *query = [self.search.searchBar.text stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet];
  NSMutableDictionary *kindCache = [NSMutableDictionary dictionary];
  NSMutableArray *filtered = [NSMutableArray array];
  for (NSDictionary *entry in LeadMessageLogEntries()) {
    if (![entry isKindOfClass:[NSDictionary class]]) continue;
    BOOL sameKind = [entry[@"kind"] isEqualToString:kind] || ([kind isEqualToString:@"deleted"] && [entry[@"kind"] isEqualToString:@"cleared"]);
    if (!sameKind) continue;
    if (chatKind && ![LeadLogChatKinds(entry, kindCache) containsObject:chatKind]) continue;
    if (query.length && !LeadLogMatches(entry, query)) continue;
    [filtered addObject:entry];
  }
  self.entries = filtered;

  BOOL showChatFilter = ![kind isEqualToString:@"profile"];
  if (self.chatFilter.hidden == showChatFilter) {
    self.chatFilter.hidden = !showChatFilter;
    CGRect frame = self.header.frame;
    frame.size.height = showChatFilter ? 92 : 52;
    self.header.frame = frame;
    self.tableView.tableHeaderView = self.header;
  }

  BOOL narrowed = chatKind || query.length;
  NSArray *emptyKeys = @[ @"UI_LOG_EMPTY_DELETED", @"UI_LOG_EMPTY_EDITED", @"UI_LOG_EMPTY_PROFILES" ];
  NSString *emptyKey = emptyKeys[MAX(0, MIN(2, self.segments.selectedSegmentIndex))];
  self.emptyTitle.text = LeadL(narrowed ? @"UI_SEARCH_EMPTY" : emptyKey);
  self.emptyHint.text = narrowed ? @"" : LeadL([kind isEqualToString:@"profile"] ? @"UI_LOG_EMPTY_PROFILES_HINT" : @"UI_LOG_EMPTY_HINT");
  self.tableView.backgroundView = filtered.count ? nil : self.emptyView;
  self.navigationItem.rightBarButtonItem.enabled = LeadMessageLogEntries().count > 0;
  [self.tableView reloadData];
}

- (void)segmentChanged {
  LeadSelectionHaptic();
  [UIView transitionWithView:self.tableView duration:0.2 options:UIViewAnimationOptionTransitionCrossDissolve animations:^{
    [self reload];
  } completion:nil];
}

- (UIView *)buildEmptyView {
  UIView *container = [UIView new];
  LeadIconTile *tile = [LeadIconTile new];
  tile.side = 56;
  [tile setSymbol:@"tray"];
  tile.translatesAutoresizingMaskIntoConstraints = NO;
  self.emptyTitle = [UILabel new];
  self.emptyTitle.font = LeadRoundedFont(18, UIFontWeightSemibold);
  self.emptyTitle.textAlignment = NSTextAlignmentCenter;
  UILabel *hint = [UILabel new];
  self.emptyHint = hint;
  hint.text = LeadL(@"UI_LOG_EMPTY_HINT");
  hint.font = LeadFont(14, UIFontWeightRegular);
  hint.textColor = UIColor.secondaryLabelColor;
  hint.textAlignment = NSTextAlignmentCenter;
  hint.numberOfLines = 0;
  UIStackView *stack = [[UIStackView alloc] initWithArrangedSubviews:@[ tile, self.emptyTitle, hint ]];
  stack.axis = UILayoutConstraintAxisVertical;
  stack.alignment = UIStackViewAlignmentCenter;
  stack.spacing = 10;
  [stack setCustomSpacing:16 afterView:tile];
  stack.translatesAutoresizingMaskIntoConstraints = NO;
  [container addSubview:stack];
  [NSLayoutConstraint activateConstraints:@[
    [tile.widthAnchor constraintEqualToConstant:56],
    [tile.heightAnchor constraintEqualToConstant:56],
    [stack.centerYAnchor constraintEqualToAnchor:container.centerYAnchor],
    [stack.leadingAnchor constraintEqualToAnchor:container.leadingAnchor constant:40],
    [stack.trailingAnchor constraintEqualToAnchor:container.trailingAnchor constant:-40],
  ]];
  return container;
}

#pragma mark - Formatting

NSString *LeadProfileChangeText(NSDictionary *entry) {
  NSString *field = entry[@"field"];
  NSString *old = [entry[@"old"] isKindOfClass:[NSString class]] ? entry[@"old"] : nil;
  NSString *now = [entry[@"text"] isKindOfClass:[NSString class]] ? entry[@"text"] : nil;
  if ([field isEqualToString:@"photo"]) return LeadL(@"UI_PROFILE_PHOTO_CHANGED");
  if ([field isEqualToString:@"photo_removed"]) return LeadL(@"UI_PROFILE_PHOTO_REMOVED");
  if ([field isEqualToString:@"username"]) {
    return [NSString stringWithFormat:@"%@: %@ → %@", LeadL(@"UI_PROFILE_USERNAME"),
            old.length ? [@"@" stringByAppendingString:old] : @"—", now.length ? [@"@" stringByAppendingString:now] : @"—"];
  }
  return [NSString stringWithFormat:@"%@: %@ → %@", LeadL(@"UI_PROFILE_NAME"), old ?: @"—", now ?: @"—"];
}

static NSString *LeadLogText(id value) {
  NSString *text = [value isKindOfClass:[NSString class]] ? value : nil;
  if (!text) return nil;
  if ([text isEqualToString:@"[media]"]) return LeadL(@"UI_LOG_MEDIA");
  return text;
}

- (NSString *)titleForEntry:(NSDictionary *)entry {
  return LeadTitleForLogEntry(entry);
}

- (NSString *)timeForEntry:(NSDictionary *)entry {
  NSDate *date = [NSDate dateWithTimeIntervalSince1970:[entry[@"date"] doubleValue]];
  static NSDateFormatter *time, *day;
  static dispatch_once_t once;
  dispatch_once(&once, ^{
    time = [NSDateFormatter new];
    [time setLocalizedDateFormatFromTemplate:@"jjmm"];
    day = [NSDateFormatter new];
    [day setLocalizedDateFormatFromTemplate:@"dMMM"];
  });
  return [NSCalendar.currentCalendar isDateInToday:date] ? [time stringFromDate:date] : [day stringFromDate:date];
}

- (NSAttributedString *)detailForEntry:(NSDictionary *)entry {
  UIFont *font = LeadFont(14, UIFontWeightRegular);
  if ([entry[@"kind"] isEqualToString:@"profile"]) {
    return [[NSAttributedString alloc] initWithString:LeadProfileChangeText(entry) attributes:@{
      NSFontAttributeName : font,
      NSForegroundColorAttributeName : UIColor.secondaryLabelColor,
    }];
  }
  if ([entry[@"kind"] isEqualToString:@"cleared"]) {
    return [[NSAttributedString alloc] initWithString:LeadClearedText(entry) attributes:@{
      NSFontAttributeName : LeadFont(14, UIFontWeightSemibold),
      NSForegroundColorAttributeName : UIColor.systemRedColor,
    }];
  }
  NSString *text = LeadLogText(entry[@"text"]);
  if ([entry[@"kind"] isEqualToString:@"edited"]) {
    NSMutableAttributedString *result = [NSMutableAttributedString new];
    NSString *old = LeadLogText(entry[@"old"]);
    if (old.length) {
      [result appendAttributedString:[[NSAttributedString alloc] initWithString:old attributes:@{
        NSFontAttributeName : font,
        NSForegroundColorAttributeName : UIColor.tertiaryLabelColor,
        NSStrikethroughStyleAttributeName : @(NSUnderlineStyleSingle),
      }]];
      [result appendAttributedString:[[NSAttributedString alloc] initWithString:@"\n" attributes:@{ NSFontAttributeName : font }]];
    }
    [result appendAttributedString:[[NSAttributedString alloc] initWithString:text ?: @"" attributes:@{
      NSFontAttributeName : font,
      NSForegroundColorAttributeName : UIColor.labelColor,
    }]];
    return result;
  }
  if (text.length == 0) {
    return [[NSAttributedString alloc] initWithString:LeadL(@"UI_LOG_NO_TEXT") attributes:@{
      NSFontAttributeName : [UIFont italicSystemFontOfSize:14],
      NSForegroundColorAttributeName : UIColor.tertiaryLabelColor,
    }];
  }
  return [[NSAttributedString alloc] initWithString:text attributes:@{
    NSFontAttributeName : font,
    NSForegroundColorAttributeName : UIColor.secondaryLabelColor,
  }];
}

#pragma mark - Table

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
  return self.entries.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
  NSDictionary *entry = self.entries[indexPath.row];
  LeadCell *cell = [tableView dequeueReusableCellWithIdentifier:@"LeadCell" forIndexPath:indexPath];
  NSString *title = [self titleForEntry:entry];
  [cell configureTitle:title subtitle:@" " symbol:nil];
  BOOL named = [entry[@"name"] length] > 0 || [entry[@"username"] length] > 0;
  if (named) {
    NSRange first = [title rangeOfComposedCharacterSequenceAtIndex:0];
    [cell.tile setText:[[title substringWithRange:first] uppercaseString]];
  } else {
    // Chat never seen by name: show what kind of event it is instead of a stray letter.
    NSString *kind = entry[@"kind"];
    [cell.tile setSymbol:[kind isEqualToString:@"edited"] ? @"pencil" : [kind isEqualToString:@"profile"] ? @"person" : [kind isEqualToString:@"cleared"] ? LeadClearedSymbol() : @"trash"];
  }
  cell.subtitleLabel.attributedText = [self detailForEntry:entry];
  cell.subtitleLabel.numberOfLines = 6;
  [cell showValue:[self timeForEntry:entry] chevron:NO];
  return cell;
}

- (NSString *)urlForEntry:(NSDictionary *)entry {
  return LeadURLForLogEntry(entry);
}

NSString *LeadURLForLogEntry(NSDictionary *entry) {
  NSString *peer = entry[@"peer"];
  if (![peer isKindOfClass:[NSString class]] || peer.length < 2) return nil;
  NSString *rawId = [peer substringFromIndex:1];
  NSString *username = [entry[@"username"] isKindOfClass:[NSString class]] ? entry[@"username"] : nil;
  long long messageId = [entry[@"id"] longLongValue];
  if ([peer hasPrefix:@"c"] && messageId == 0) {
    return username.length ? [NSString stringWithFormat:@"tg://resolve?domain=%@", username] : nil;
  }
  if ([peer hasPrefix:@"c"]) {
    return username.length ? [NSString stringWithFormat:@"tg://resolve?domain=%@&post=%lld", username, messageId]
                           : [NSString stringWithFormat:@"tg://privatepost?channel=%@&post=%lld", rawId, messageId];
  }
  // Private chats and basic groups open on the chat itself, not the profile: with a
  // username at the message, without one through lead://chat (LeadOpenTelegramURL).
  if ([peer hasPrefix:@"u"]) {
    if (username.length) {
      return messageId > 0 ? [NSString stringWithFormat:@"tg://resolve?domain=%@&post=%lld", username, messageId]
                           : [NSString stringWithFormat:@"tg://resolve?domain=%@", username];
    }
    return [NSString stringWithFormat:@"lead://chat?user=%@", rawId];
  }
  if ([peer hasPrefix:@"g"]) {
    return [NSString stringWithFormat:@"lead://chat?group=%@", rawId];
  }
  return nil;
}

- (void)openEntry:(NSDictionary *)entry {
  NSString *url = [self urlForEntry:entry];
  if (!url) {
    [LeadToast showText:LeadL(@"UI_LOG_CANT_OPEN") symbol:@"exclamationmark.circle" inView:self.view];
    return;
  }
  LeadOpenTelegramURL(url);
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
  [tableView deselectRowAtIndexPath:indexPath animated:YES];
  [self openEntry:self.entries[indexPath.row]];
}

- (UIContextMenuConfiguration *)tableView:(UITableView *)tableView
    contextMenuConfigurationForRowAtIndexPath:(NSIndexPath *)indexPath
                                        point:(CGPoint)point {
  NSDictionary *entry = self.entries[indexPath.row];
  __weak typeof(self) weakSelf = self;
  return [UIContextMenuConfiguration configurationWithIdentifier:nil previewProvider:nil actionProvider:^UIMenu *(__unused NSArray *suggested) {
    NSMutableArray *actions = [NSMutableArray array];
    NSString *text = LeadLogText(entry[@"text"]);
    if (text.length) {
      [actions addObject:[UIAction actionWithTitle:LeadL(@"UI_COPY") image:[UIImage systemImageNamed:@"doc.on.doc"] identifier:nil handler:^(__unused UIAction *action) {
        [UIPasteboard generalPasteboard].string = text;
        [LeadToast showText:LeadL(@"UI_COPIED") symbol:@"checkmark" inView:weakSelf.view];
      }]];
    }
    if ([weakSelf urlForEntry:entry]) {
      [actions addObject:[UIAction actionWithTitle:LeadL(@"UI_LOG_OPEN") image:[UIImage systemImageNamed:@"arrow.up.forward.app"] identifier:nil handler:^(__unused UIAction *action) {
        [weakSelf openEntry:entry];
      }]];
    }
    NSString *channelId = LeadAntiRevokeExclusionKey(entry[@"peer"]);
    if (channelId) {
      BOOL excluded = LeadIsAntiRevokeExcluded(channelId);
      UIAction *toggle = [UIAction actionWithTitle:LeadL(excluded ? @"UI_LOG_INCLUDE_CHAT" : @"UI_LOG_EXCLUDE_CHAT")
                                             image:[UIImage systemImageNamed:excluded ? @"trash.slash" : @"trash"]
                                        identifier:nil
                                           handler:^(__unused UIAction *action) {
        LeadSetAntiRevokeExcluded(channelId, !excluded, [weakSelf titleForEntry:entry]);
        [LeadToast showText:LeadL(excluded ? @"UI_LOG_INCLUDED" : @"UI_LOG_EXCLUDED") symbol:@"checkmark" inView:weakSelf.view];
      }];
      [actions addObject:toggle];
    }
    return [UIMenu menuWithTitle:@"" children:actions];
  }];
}


- (void)clearTapped {
  UIAlertController *alert = [UIAlertController alertControllerWithTitle:LeadL(@"UI_LOG_CLEAR_CONFIRM") message:nil preferredStyle:UIAlertControllerStyleAlert];
  [alert addAction:[UIAlertAction actionWithTitle:LeadL(@"CANCEL") style:UIAlertActionStyleCancel handler:nil]];
  [alert addAction:[UIAlertAction actionWithTitle:LeadL(@"UI_CLEAR") style:UIAlertActionStyleDestructive handler:^(__unused UIAlertAction *action) {
    Class parser = NSClassFromString(@"TLParser");
    SEL selector = NSSelectorFromString(@"clearMessageLog");
    if ([parser respondsToSelector:selector]) ((void (*)(id, SEL))objc_msgSend)(parser, selector);
    LeadImpactHaptic(UIImpactFeedbackStyleMedium);
  }]];
  [self presentViewController:alert animated:YES completion:nil];
}

@end

#pragma mark - Deletion banner

// "Anna · deleted a message" at the top of Telegram when Anti-Revoke catches a
// deletion. Deletions arriving together (a cleared chat) collapse into one banner.
// "Cleared the whole chat · 120 messages" (TLParser's cleared-history entries).
NSString *LeadClearedText(NSDictionary *entry) {
  return [NSString stringWithFormat:LeadL(@"UI_LOG_CLEARED"), (long)[entry[@"count"] integerValue]];
}

NSString *LeadClearedSymbol(void) {
  return [UIImage systemImageNamed:@"eraser"] ? @"eraser" : @"trash.slash";
}

@implementation LeadDeletionBanner {
  NSMutableArray<NSDictionary *> *_pending;
  UIView *_current;
}

+ (instancetype)shared {
  static LeadDeletionBanner *banner;
  static dispatch_once_t once;
  dispatch_once(&once, ^{
    banner = [LeadDeletionBanner new];
  });
  return banner;
}

+ (void)install {
  [[NSNotificationCenter defaultCenter] addObserver:[self shared] selector:@selector(deletion:) name:@"LeadDeletionBanner" object:nil];
}

- (void)deletion:(NSNotification *)note {
  if (!note.userInfo) return;
  if (!_pending) _pending = [NSMutableArray array];
  [_pending addObject:note.userInfo];
  if (_pending.count == 1) {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
      [self flush];
    });
  }
}

- (void)flush {
  NSArray *entries = [_pending copy];
  [_pending removeAllObjects];
  if (entries.count == 0) return;
  // A cleared history gets its own banner: it says more than "N messages deleted".
  for (NSDictionary *entry in entries) {
    if (![entry[@"kind"] isEqual:@"cleared"]) continue;
    [self showTitle:LeadBannerName(entry) detail:LeadClearedText(entry) symbol:LeadClearedSymbol() tint:UIColor.systemOrangeColor entry:entry];
    return;
  }
  NSDictionary *first = entries.firstObject;
  NSString *text = LeadLogText(first[@"text"]);
  NSString *detail = entries.count > 1 ? [NSString stringWithFormat:LeadL(@"UI_BANNER_MANY"), (long)entries.count]
                                       : (text.length ? [NSString stringWithFormat:@"%@: %@", LeadL(@"UI_BANNER_ONE"), text] : LeadL(@"UI_BANNER_ONE"));
  [self showTitle:LeadBannerName(first) detail:detail symbol:@"trash.fill" tint:UIColor.systemRedColor entry:entries.count == 1 ? first : nil];
}

static NSString *LeadBannerName(NSDictionary *entry) {
  NSString *name = entry[@"name"];
  return [name isKindOfClass:[NSString class]] && name.length ? name : LeadL(@"UI_BANNER_FALLBACK");
}

- (void)showTitle:(NSString *)title detail:(NSString *)detail symbol:(NSString *)symbol tint:(UIColor *)tint entry:(NSDictionary *)entry {
  NSString *url = entry ? LeadURLForLogEntry(entry) : nil;
  [LeadBanner showTitle:title detail:detail symbol:symbol tint:tint duration:3.5 window:LeadMainWindow()
                  onTap:url ? ^{ LeadOpenTelegramURL(url); } : nil
            onLongPress:^(UIView *banner) { [self offerToTurnOffFrom:banner]; }];
}

// Long press: offer to turn the banner off without going through the menu.
- (void)offerToTurnOffFrom:(UIView *)banner {
  UIViewController *host = LeadTopPresenter();
  if (!host) return;
  UIAlertController *alert = [UIAlertController alertControllerWithTitle:LeadL(@"UI_BANNER_DISABLE_TITLE")
                                                                 message:LeadL(@"UI_BANNER_DISABLE_MESSAGE")
                                                          preferredStyle:UIAlertControllerStyleActionSheet];
  [alert addAction:[UIAlertAction actionWithTitle:LeadL(@"UI_BANNER_DISABLE_ACTION") style:UIAlertActionStyleDestructive handler:^(__unused UIAlertAction *action) {
    LeadSetBool(kDeletionBanner, NO);
    [LeadToast showText:LeadL(@"UI_BANNER_DISABLED") symbol:@"bell.slash" inView:host.view];
  }]];
  [alert addAction:[UIAlertAction actionWithTitle:LeadL(@"CANCEL") style:UIAlertActionStyleCancel handler:^(__unused UIAlertAction *action) {
    [LeadBanner dismiss];
  }]];
  // The banner lives in its own window; anchor the iPad popover in the presenter's.
  alert.popoverPresentationController.sourceView = host.view;
  alert.popoverPresentationController.sourceRect = [banner convertRect:banner.bounds toCoordinateSpace:host.view];
  [host presentViewController:alert animated:YES completion:nil];
}

@end

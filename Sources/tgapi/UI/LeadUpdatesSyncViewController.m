#import "LeadMenu.h"
#import "Headers.h"
#import "../Headers.h"

// Updates, sync between clients and settings transfer, on one page: on the home screen
// they took four rows. Switches here never reload their own row: a reload mid-animation
// is what made them jump. Other rows get their text replaced in place.

static NSString *const kUpdatesSyncCellId = @"LeadUpdatesSyncCell";

typedef NS_ENUM(NSInteger, LeadUpdatesSyncSection) {
  LeadUpdatesSyncSectionUpdates = 0,
  LeadUpdatesSyncSectionSync,
  LeadUpdatesSyncSectionTransfer,
  LeadUpdatesSyncSectionCount
};

typedef NS_ENUM(NSInteger, LeadUpdatesRow) {
  LeadUpdatesRowAutomatic = 0,
  LeadUpdatesRowCheck,
  LeadUpdatesRowCount
};

typedef NS_ENUM(NSInteger, LeadTransferRow) {
  LeadTransferRowExport = 0,
  LeadTransferRowImport,
  LeadTransferRowCount
};

@interface LeadUpdatesSyncViewController ()
@property (nonatomic, assign) BOOL checking;
@end

@implementation LeadUpdatesSyncViewController

- (instancetype)init {
  return [super initWithStyle:UITableViewStyleInsetGrouped];
}

- (void)viewDidLoad {
  [super viewDidLoad];
  self.title = LeadL(@"UI_DATA_TITLE");
  self.navigationItem.largeTitleDisplayMode = UINavigationItemLargeTitleDisplayModeNever;
  self.tableView.backgroundColor = UIColor.systemGroupedBackgroundColor;
  self.tableView.estimatedRowHeight = 60;
  self.tableView.rowHeight = UITableViewAutomaticDimension;
  [self.tableView registerClass:[LeadCell class] forCellReuseIdentifier:kUpdatesSyncCellId];
  // Another client may sync settings in while the page is open.
  [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(refreshSyncRow) name:LeadSettingsDidChangeNotification object:nil];
}

- (void)dealloc {
  [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)viewWillAppear:(BOOL)animated {
  [super viewWillAppear:animated];
  [self.tableView reloadData];
}

#pragma mark - Table

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
  return LeadUpdatesSyncSectionCount;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
  switch (section) {
  case LeadUpdatesSyncSectionUpdates: return LeadUpdatesRowCount;
  case LeadUpdatesSyncSectionSync: return 1;
  case LeadUpdatesSyncSectionTransfer: return LeadTransferRowCount;
  }
  return 0;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
  switch (section) {
  case LeadUpdatesSyncSectionUpdates: return LeadL(@"UI_SECTION_UPDATES");
  case LeadUpdatesSyncSectionSync: return nil;  // the row's own title says it
  case LeadUpdatesSyncSectionTransfer: return LeadL(@"UI_SECTION_TRANSFER");
  }
  return nil;
}

- (NSString *)checkSubtitle {
  if (self.checking) return LeadL(@"UI_UPDATE_CHECKING");
  NSDictionary *update = LeadAvailableUpdate();
  return update ? [NSString stringWithFormat:LeadL(@"UI_UPDATE_NEW_SUBTITLE"), update[@"version"]]
                : [NSString stringWithFormat:LeadL(@"UI_UPDATE_CURRENT"), kLeadTweakVersion];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
  LeadCell *cell = [tableView dequeueReusableCellWithIdentifier:kUpdatesSyncCellId forIndexPath:indexPath];
  NSUserDefaults *defaults = NSUserDefaults.standardUserDefaults;
  __weak typeof(self) weakSelf = self;
  if (indexPath.section == LeadUpdatesSyncSectionUpdates) {
    if (indexPath.row == LeadUpdatesRowAutomatic) {
      [cell configureTitle:LeadL(@"UI_UPDATE_AUTO") subtitle:nil symbol:@"arrow.down.circle"];
      [cell showToggle:[defaults boolForKey:kLeadUpdateCheck]];
      cell.onToggle = ^(BOOL on) {
        [NSUserDefaults.standardUserDefaults setBool:on forKey:kLeadUpdateCheck];
        if (on) LeadCheckForUpdates(3600, ^(__unused NSDictionary *update) { [weakSelf refreshCheckRow]; });
      };
    } else {
      [cell configureTitle:LeadL(@"UI_UPDATE_CHECK_NOW") subtitle:[self checkSubtitle] symbol:@"arrow.clockwise"];
      [cell.tile setActive:LeadAvailableUpdate() != nil animated:NO];
      [cell showValue:nil chevron:NO];
    }
  } else if (indexPath.section == LeadUpdatesSyncSectionSync) {
    [cell configureTitle:LeadL(@"UI_SYNC_TITLE") subtitle:LeadSettingsSyncStatus() symbol:@"arrow.triangle.2.circlepath"];
    if (LeadSettingsSyncAvailable()) {
      [cell showToggle:[defaults boolForKey:kSettingsSync]];
      cell.onToggle = ^(BOOL on) {
        [NSUserDefaults.standardUserDefaults setBool:on forKey:kSettingsSync];
        if (on) LeadSettingsSyncNow();
        [weakSelf refreshSyncRow];
      };
    } else {
      [cell showValue:nil chevron:NO];
      cell.selectionStyle = UITableViewCellSelectionStyleNone;
    }
  } else if (indexPath.row == LeadTransferRowExport) {
    [cell configureTitle:LeadL(@"UI_EXPORT") subtitle:LeadL(@"UI_EXPORT_SUBTITLE") symbol:@"square.and.arrow.up"];
    [cell showValue:nil chevron:NO];
  } else {
    [cell configureTitle:LeadL(@"UI_IMPORT") subtitle:LeadL(@"UI_IMPORT_SUBTITLE") symbol:@"square.and.arrow.down"];
    [cell showValue:nil chevron:NO];
  }
  return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
  [tableView deselectRowAtIndexPath:indexPath animated:YES];
  // Rows with a switch do nothing on a tap: only the switch changes them.
  if (indexPath.section == LeadUpdatesSyncSectionUpdates && indexPath.row == LeadUpdatesRowCheck) {
    [self checkNowFrom:[tableView cellForRowAtIndexPath:indexPath]];
  } else if (indexPath.section == LeadUpdatesSyncSectionTransfer) {
    if (indexPath.row == LeadTransferRowExport) {
      LeadExportSettings(self);
    } else {
      LeadImportSettings(self);
    }
  }
}

#pragma mark - In-place updates

// New subtitle without a reload; the height animates if the text wraps differently.
- (void)setSubtitle:(NSString *)subtitle atIndexPath:(NSIndexPath *)indexPath active:(BOOL)active {
  LeadCell *cell = (LeadCell *)[self.tableView cellForRowAtIndexPath:indexPath];
  if (![cell isKindOfClass:[LeadCell class]]) return;
  if ([cell.subtitleLabel.text isEqualToString:subtitle]) {
    [cell.tile setActive:active animated:YES];
    return;
  }
  [UIView performWithoutAnimation:^{
    cell.subtitleLabel.text = subtitle;
    cell.subtitleLabel.hidden = subtitle.length == 0;
  }];
  [cell.tile setActive:active animated:YES];
  [self.tableView beginUpdates];
  [self.tableView endUpdates];
}

- (void)refreshCheckRow {
  [self setSubtitle:[self checkSubtitle]
        atIndexPath:[NSIndexPath indexPathForRow:LeadUpdatesRowCheck inSection:LeadUpdatesSyncSectionUpdates]
             active:LeadAvailableUpdate() != nil];
}

- (void)refreshSyncRow {
  NSIndexPath *path = [NSIndexPath indexPathForRow:0 inSection:LeadUpdatesSyncSectionSync];
  [self setSubtitle:LeadSettingsSyncStatus() atIndexPath:path
             active:LeadSettingsSyncAvailable() && [NSUserDefaults.standardUserDefaults boolForKey:kSettingsSync]];
}

- (void)checkNowFrom:(UIView *)source {
  if (self.checking) return;
  NSDictionary *known = LeadAvailableUpdate();
  if (known) {
    LeadPresentUpdateOptions(self, source, known);
    return;
  }
  self.checking = YES;
  [self refreshCheckRow];
  __weak typeof(self) weakSelf = self;
  LeadCheckForUpdates(0, ^(NSDictionary *update) {
    weakSelf.checking = NO;
    [weakSelf refreshCheckRow];
    if (update) {
      LeadPresentUpdateOptions(weakSelf, source, update);
    } else {
      [LeadToast showText:LeadL(@"UI_UPDATE_LATEST") symbol:@"checkmark" inView:weakSelf.view];
    }
  });
}

@end

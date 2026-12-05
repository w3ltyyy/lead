#import "LeadMenu.h"
#import "Headers.h"
#import "../Headers.h"

// Lead updates, from the repository's GitHub releases (tools/release.sh publishes one
// per version, notes from changelogs/<version>.md). The menu shows a card for a newer
// version, and the app shows one banner per version after launch. Answers are cached
// and revalidated with an ETag, well inside GitHub's 60 requests an hour.

static NSString *const kLeadReleasesURL = @"https://api.github.com/repos/w3ltyyy/lead/releases/latest";
static NSString *const kLeadChannelURL = @"https://t.me/Leadgramm";
static NSString *const kLeadUpdateCacheKey = @"LeadUpdateCache";     // {version, url, body, etag, checkedAt}
static NSString *const kLeadUpdateBannerKey = @"LeadUpdateBannerShown"; // version a banner was shown for

static BOOL LeadIsNewer(NSString *version) {
  return version.length && [version compare:kLeadTweakVersion options:NSNumericSearch] == NSOrderedDescending;
}

// The notes' bullets in the menu's language: the body has "## ru" and "## en" sections.
static NSArray<NSString *> *LeadReleaseBullets(NSString *body) {
  if (![body isKindOfClass:[NSString class]]) return @[];
  NSString *language = [[NSUserDefaults standardUserDefaults] stringForKey:@"LeadLanguage"] ?: @"en";
  NSString *wanted = [language isEqualToString:@"ru"] ? @"ru" : @"en";
  NSMutableArray *bullets = [NSMutableArray array];
  NSString *section = nil;
  for (NSString *raw in [body componentsSeparatedByCharactersInSet:NSCharacterSet.newlineCharacterSet]) {
    NSString *line = [raw stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet];
    if ([line hasPrefix:@"## "]) {
      section = [[line substringFromIndex:3] lowercaseString];
    } else if ([line hasPrefix:@"---"]) {
      section = nil;
    } else if ([section isEqualToString:wanted] && ([line hasPrefix:@"•"] || [line hasPrefix:@"- "] || [line hasPrefix:@"* "])) {
      NSString *text = [[line substringFromIndex:1] stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet];
      if (text.length) [bullets addObject:text];
    }
  }
  return bullets;
}

NSDictionary *LeadAvailableUpdate(void) {
  NSDictionary *cache = [[NSUserDefaults standardUserDefaults] dictionaryForKey:kLeadUpdateCacheKey];
  NSString *version = cache[@"version"];
  if (![version isKindOfClass:[NSString class]] || !LeadIsNewer(version)) return nil;
  NSString *url = [cache[@"url"] isKindOfClass:[NSString class]] ? cache[@"url"] : @"https://github.com/w3ltyyy/lead/releases";
  return @{ @"version" : version, @"url" : url, @"notes" : LeadReleaseBullets(cache[@"body"]) };
}

void LeadCheckForUpdates(NSTimeInterval maxAge, void (^done)(NSDictionary *update)) {
  NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
  NSDictionary *cache = [defaults dictionaryForKey:kLeadUpdateCacheKey];
  void (^finish)(void) = ^{
    dispatch_async(dispatch_get_main_queue(), ^{
      if (done) done(LeadAvailableUpdate());
    });
  };
  if (CFAbsoluteTimeGetCurrent() - [cache[@"checkedAt"] doubleValue] < maxAge) {
    finish();
    return;
  }
  NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:[NSURL URLWithString:kLeadReleasesURL]];
  request.timeoutInterval = 10;
  request.cachePolicy = NSURLRequestReloadIgnoringLocalCacheData;
  [request setValue:@"application/vnd.github+json" forHTTPHeaderField:@"Accept"];
  [request setValue:[NSString stringWithFormat:@"Lead/%@", kLeadTweakVersion] forHTTPHeaderField:@"User-Agent"];
  NSString *etag = cache[@"etag"];
  if ([etag isKindOfClass:[NSString class]] && cache[@"version"]) [request setValue:etag forHTTPHeaderField:@"If-None-Match"];
  [[[NSURLSession sharedSession] dataTaskWithRequest:request completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
    NSInteger status = [response isKindOfClass:[NSHTTPURLResponse class]] ? ((NSHTTPURLResponse *)response).statusCode : 0;
    NSMutableDictionary *updated = [cache mutableCopy] ?: [NSMutableDictionary dictionary];
    if (status == 200 && data) {
      NSDictionary *release = [NSJSONSerialization JSONObjectWithData:data options:0 error:nil];
      NSString *tag = [release isKindOfClass:[NSDictionary class]] ? release[@"tag_name"] : nil;
      if ([tag isKindOfClass:[NSString class]] && ![release[@"draft"] boolValue] && ![release[@"prerelease"] boolValue]) {
        updated[@"version"] = [tag hasPrefix:@"v"] ? [tag substringFromIndex:1] : tag;
        updated[@"url"] = [release[@"html_url"] isKindOfClass:[NSString class]] ? release[@"html_url"] : @"";
        updated[@"body"] = [release[@"body"] isKindOfClass:[NSString class]] ? release[@"body"] : @"";
        NSString *newTag = ((NSHTTPURLResponse *)response).allHeaderFields[@"Etag"] ?: ((NSHTTPURLResponse *)response).allHeaderFields[@"ETag"];
        if ([newTag isKindOfClass:[NSString class]]) updated[@"etag"] = newTag;
      }
    }
    // 304: unchanged. Anything else (offline, rate limit): keep what we had, try again later.
    if (status == 200 || status == 304) {
      updated[@"checkedAt"] = @(CFAbsoluteTimeGetCurrent());
      [defaults setObject:updated forKey:kLeadUpdateCacheKey];
    }
    finish();
  }] resume];
}

void LeadPresentUpdateOptions(UIViewController *host, UIView *source, NSDictionary *update) {
  if (!host || !update) return;
  NSString *title = [NSString stringWithFormat:LeadL(@"UI_UPDATE_AVAILABLE"), update[@"version"]];
  NSArray *notes = update[@"notes"];
  NSString *message = notes.count ? [@"• " stringByAppendingString:[notes componentsJoinedByString:@"\n• "]] : nil;
  UIAlertController *sheet = [UIAlertController alertControllerWithTitle:title message:message preferredStyle:UIAlertControllerStyleActionSheet];
  [sheet addAction:[UIAlertAction actionWithTitle:LeadL(@"UI_UPDATE_CHANNEL") style:UIAlertActionStyleDefault handler:^(__unused UIAlertAction *action) {
    LeadOpenTelegramURL(kLeadChannelURL);
  }]];
  [sheet addAction:[UIAlertAction actionWithTitle:LeadL(@"UI_UPDATE_GITHUB") style:UIAlertActionStyleDefault handler:^(__unused UIAlertAction *action) {
    [[UIApplication sharedApplication] openURL:[NSURL URLWithString:update[@"url"]] options:@{} completionHandler:nil];
  }]];
  [sheet addAction:[UIAlertAction actionWithTitle:LeadL(@"CANCEL") style:UIAlertActionStyleCancel handler:nil]];
  UIView *anchor = source.window ? source : host.view;
  sheet.popoverPresentationController.sourceView = anchor;
  sheet.popoverPresentationController.sourceRect = anchor == source ? source.bounds : CGRectMake(CGRectGetMidX(host.view.bounds), CGRectGetMidY(host.view.bounds), 1, 1);
  if (anchor != source) sheet.popoverPresentationController.permittedArrowDirections = 0;
  [host presentViewController:sheet animated:YES completion:nil];
}

#pragma mark - Banner

static void LeadShowUpdateBanner(NSDictionary *update) {
  NSArray *notes = update[@"notes"];
  [LeadBanner showTitle:[NSString stringWithFormat:LeadL(@"UI_UPDATE_AVAILABLE"), update[@"version"]]
                 detail:notes.count ? notes.firstObject : LeadL(@"UI_UPDATE_TAP")
                 symbol:@"arrow.down"
                   tint:UIColor.systemBlueColor
               duration:6
                 window:LeadMainWindow()
                  onTap:^{ LeadPresentUpdateOptions(LeadTopPresenter(), nil, update); }
            onLongPress:nil];
}

// After launch: at most one question to GitHub every 6 hours, one banner per version.
void LeadUpdatesStart(void) {
  dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(15 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
    if (![[NSUserDefaults standardUserDefaults] boolForKey:kLeadUpdateCheck]) return;
    LeadCheckForUpdates(6 * 3600, ^(NSDictionary *update) {
      NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
      if (!update || [[defaults stringForKey:kLeadUpdateBannerKey] isEqualToString:update[@"version"]]) return;
      if (UIApplication.sharedApplication.applicationState != UIApplicationStateActive) return;
      [defaults setObject:update[@"version"] forKey:kLeadUpdateBannerKey];
      LeadShowUpdateBanner(update);
    });
  });
}

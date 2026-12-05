#import "Headers.h"
#import <mach-o/dyld.h>
#import <objc/runtime.h>

static BOOL LeadIsNotificationExtensionProcess(void) {
	NSBundle *bundle = [NSBundle mainBundle];
	NSString *bundleId = bundle.bundleIdentifier ?: @"";
	NSString *processName = [NSProcessInfo processInfo].processName ?: @"";
	NSString *executableName = bundle.executablePath.lastPathComponent ?: @"";
	NSDictionary *extensionInfo = bundle.infoDictionary[@"NSExtension"];
	NSString *extensionPoint = extensionInfo[@"NSExtensionPointIdentifier"] ?: @"";
	NSString *identity = [[NSString stringWithFormat:@"%@ %@ %@ %@", bundleId, processName, executableName, extensionPoint] lowercaseString];
	return [identity containsString:@"notificationservice"] ||
	       [identity containsString:@"notificationcontent"] ||
	       [identity containsString:@"com.apple.usernotifications.service"];
}

bool shouldFixFilePicker() {
	if (LeadIsNotificationExtensionProcess()) return false;
	return [[NSUserDefaults standardUserDefaults] boolForKey:FILE_PICKER_FIX_KEY];
}

%hook LegacyMediaPickerDocumentViewController 

- (id)initForOpeningContentTypes:(id)types  asCopy:(BOOL)copy {
	if (!shouldFixFilePicker()) {
		return %orig;
	}
	
	return %orig(types, YES);
}

- (id)initWithDocumentTypes:(id)types  inMode:(NSUInteger)mode {
	if (!shouldFixFilePicker()) {
		return %orig;
	}
	
	return %orig(types, 0); // Copy Mode
}

%end

%hook LegacyMediaPickerUIICloudFileController

- (void)documentPicker:(id)picker didPickDocumentAtURL:(NSURL *)docUrl {
	
	if (!shouldFixFilePicker()) {
		%orig;
		return;
	}
		
    if (!docUrl) return;
    
    NSURL *url = docUrl;
    
    NSString *customFolderName = [NSString stringWithFormat:@"choco-%@", [[NSUUID UUID] UUIDString]];
	NSString *uglyHackPath = [NSTemporaryDirectory() stringByAppendingPathComponent:FILE_PICKER_PATH];
	NSString *ourPath = [uglyHackPath stringByAppendingPathComponent:customFolderName];
		
    
    NSFileManager *manager = [NSFileManager defaultManager];
    if (![manager fileExistsAtPath:ourPath]) {
        [manager createDirectoryAtPath:ourPath
           withIntermediateDirectories:YES
                            attributes:nil
                                 error:nil];
    }
    
    NSString *fileName = [url lastPathComponent];
    NSString *destinationPath = [ourPath stringByAppendingPathComponent:fileName];
    NSURL *destinationURL = [NSURL fileURLWithPath:destinationPath];
    
    [manager moveItemAtURL:url toURL:destinationURL error:nil];
    
    %orig(picker, destinationURL);
}

- (void)documentPicker:(id)picker didPickDocumentsAtURLs:(NSArray<NSURL *> *)urls {
	if (!shouldFixFilePicker()) {
		%orig;
		return;
	}
	
    NSMutableArray *newURLs = [NSMutableArray array];
	
    if (urls.count > 0) {
        NSString *customFolderName = [NSString stringWithFormat:@"choco-%@", [[NSUUID UUID] UUIDString]];
        NSString *uglyHackPath = [NSTemporaryDirectory() stringByAppendingPathComponent:FILE_PICKER_PATH];
		NSString *ourPath = [uglyHackPath stringByAppendingPathComponent:customFolderName];
        
        NSFileManager *manager = [NSFileManager defaultManager];
        if (![manager fileExistsAtPath:ourPath]) {
            [manager createDirectoryAtPath:ourPath
               withIntermediateDirectories:YES
                                attributes:nil
                                     error:nil];
        }

        for (NSURL *url in urls) {
            NSString *fileName = [url lastPathComponent];
            NSString *destinationPath = [ourPath stringByAppendingPathComponent:fileName];
            NSURL *destinationURL = [NSURL fileURLWithPath:destinationPath];
			
            [manager moveItemAtURL:url toURL:destinationURL error:nil];
            [newURLs addObject:destinationURL];
        }
    }
	
    %orig(picker, newURLs);
}

%end


%hook NSURL

- (BOOL)startAccessingSecurityScopedResource {
	if (!shouldFixFilePicker()) {
		return %orig;
	}
		
    if ([self.path containsString:FILE_PICKER_PATH]) {
        NSFileManager *fm = [NSFileManager defaultManager];
        if ([fm fileExistsAtPath:self.path]) {
            return YES;
        } else {
            return NO;
        }
    }
    return %orig;
}

%end

// The two picker classes are private Swift classes in LegacyMediaPickerUI, inside the
// client's UI framework (TelegramUIFramework, TurritUIFramework...). Their ObjC names
// carry a hash of the source file, so they're looked up by the readable part.
//
// Never objc_getClassList here: it realizes every class in the process, including Swift
// classes Telegram 13.5 only ever touches on newer iOS. On iOS 15/16 setting those up
// jumps to a runtime function that isn't there, and the app dies at launch
// (EXC_BAD_ACCESS, pc 0). objc_copyClassNamesForImage only reads names, and
// objc_lookUpClass sets up just the two classes we hook.
static const char *const kDocumentPickerName = "_TtC19LegacyMediaPickerUIP33_64C09C3310C8117D77D0819BBA77FD8A28DocumentPickerViewController";
static const char *const kICloudControllerName = "_TtC19LegacyMediaPickerUIP33_64C09C3310C8117D77D0819BBA77FD8A26LegacyICloudFileController";

static BOOL LeadFindPickerClassNames(NSString **documentPicker, NSString **iCloudController) {
	// Only the client's own binaries (its UI framework, or the main executable in forks
	// that link everything in); /private/var and /var are the same place, so match by
	// the .app folder name.
	NSString *appFolder = [NSString stringWithFormat:@"/%@/", [NSBundle mainBundle].bundlePath.lastPathComponent];
	uint32_t imageCount = _dyld_image_count();
	for (uint32_t i = 0; i < imageCount; i++) {
		const char *image = _dyld_get_image_name(i);
		if (!image || strstr(image, "Lead.dylib")) continue;
		NSString *imagePath = [NSString stringWithUTF8String:image];
		if (![imagePath containsString:appFolder]) continue;
		unsigned int count = 0;
		const char **names = objc_copyClassNamesForImage(image, &count);
		if (!names) continue;
		for (unsigned int j = 0; j < count; j++) {
			const char *name = names[j];
			if (!name || !strstr(name, "LegacyMediaPickerUI")) continue;
			if (!*documentPicker && strstr(name, "DocumentPickerViewController")) {
				*documentPicker = [NSString stringWithUTF8String:name];
			} else if (!*iCloudController && strstr(name, "LegacyICloudFileController") && strncmp(name, "_Tt", 3) == 0) {
				*iCloudController = [NSString stringWithUTF8String:name];
			}
			if (*documentPicker && *iCloudController) break;
		}
		free(names);
		if (*documentPicker && *iCloudController) return YES;
	}
	return *documentPicker && *iCloudController;
}

__attribute__((constructor))
static void initFileHooks() {
	if (LeadIsNotificationExtensionProcess()) return;
	// The share extension has no file picker to fix.
	if ([[NSBundle mainBundle].bundlePath hasSuffix:@".appex"]) return;

	dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.4 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
		Class documentPicker = objc_lookUpClass(kDocumentPickerName);
		Class iCloudController = objc_lookUpClass(kICloudControllerName);
		if (!documentPicker || !iCloudController) {
			NSString *documentName = nil, *iCloudName = nil;
			if (LeadFindPickerClassNames(&documentName, &iCloudName)) {
				documentPicker = objc_lookUpClass(documentName.UTF8String);
				iCloudController = objc_lookUpClass(iCloudName.UTF8String);
			}
		}
		if (documentPicker && iCloudController) {
			%init(
				LegacyMediaPickerDocumentViewController = documentPicker,
				LegacyMediaPickerUIICloudFileController = iCloudController
			);
		} else {
			customLog2(@"Failed to find required classes.");
		}
	});
}

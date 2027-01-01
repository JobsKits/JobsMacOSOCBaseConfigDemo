//
//  JobsMacFiles.m
//  JobsMacFiles
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import "JobsMacFiles.h"

@implementation JobsMacFiles

+ (void)chooseFileIn:(NSWindow *)window
   completionHandler:(void (^)(JobsMacFileInfo * _Nullable_result, NSError * _Nullable))completionHandler {
    NSOpenPanel *panel = NSOpenPanel.openPanel;
    panel.canChooseDirectories = NO;
    panel.canChooseFiles = YES;
    panel.allowsMultipleSelection = NO;
    [panel beginSheetModalForWindow:window completionHandler:^(NSModalResponse response) {
        if (response != NSModalResponseOK || !panel.URL) {
            completionHandler(nil, nil);
            return;
        }
        NSError *error = nil;
        JobsMacFileInfo *file = [self infoFor:panel.URL error:&error];
        completionHandler(file, error);
    }];
}

+ (void)export:(NSString *)text
 suggestedName:(NSString *)suggestedName
            in:(NSWindow *)window
completionHandler:(void (^)(NSURL * _Nullable_result, NSError * _Nullable))completionHandler {
    NSSavePanel *panel = NSSavePanel.savePanel;
    panel.allowedContentTypes = @[UTTypePlainText];
    panel.nameFieldStringValue = suggestedName;
    NSString *snapshot = text.copy;
    [panel beginSheetModalForWindow:window completionHandler:^(NSModalResponse response) {
        if (response != NSModalResponseOK || !panel.URL) {
            completionHandler(nil, nil);
            return;
        }
        NSError *error = nil;
        BOOL saved = [self writeText:snapshot to:panel.URL error:&error];
        completionHandler(saved ? panel.URL : nil, error);
    }];
}

+ (nullable JobsMacFileInfo *)infoFor:(NSURL *)url
                                error:(NSError **)error {
    if (!url.isFileURL) {
        if (error) {
            *error = [NSError errorWithDomain:NSCocoaErrorDomain
                                         code:NSFileReadUnsupportedSchemeError
                                     userInfo:nil];
        };return nil;
    }

    /// 用新 URL 绕开面板缓存，保证再次定位前能发现文件已被移除。
    NSURL *source = [NSURL fileURLWithPath:url.path isDirectory:NO];
    NSArray *keys = @[NSURLIsRegularFileKey,
                      NSURLIsDirectoryKey,
                      NSURLFileSizeKey,
                      NSURLContentModificationDateKey];
    NSDictionary *values = [source resourceValuesForKeys:keys error:error];
    if (!values) {
        return nil;
    }
    if (![values[NSURLIsRegularFileKey] boolValue]) {
        if (error) {
            *error = [NSError errorWithDomain:NSPOSIXErrorDomain
                                         code:[values[NSURLIsDirectoryKey] boolValue] ? EISDIR : EINVAL
                                     userInfo:nil];
        };return nil;
    };return [[JobsMacFileInfo alloc] initWithURL:url
                                            size:values[NSURLFileSizeKey]
                                      modifiedAt:values[NSURLContentModificationDateKey]];
}

+ (BOOL)writeText:(NSString *)text
               to:(NSURL *)url
            error:(NSError **)error {
    if (!url.isFileURL) {
        if (error) {
            *error = [NSError errorWithDomain:NSCocoaErrorDomain
                                         code:NSFileWriteUnsupportedSchemeError
                                     userInfo:nil];
        };return NO;
    };return [text writeToURL:url atomically:YES encoding:NSUTF8StringEncoding error:error];
}

+ (BOOL)reveal:(NSURL *)url
         error:(NSError **)error {
    JobsMacFileInfo *file = [self infoFor:url error:error];
    if (!file) {
        return NO;
    }
    [NSWorkspace.sharedWorkspace activateFileViewerSelectingURLs:@[file.url]];
    return YES;
}

@end

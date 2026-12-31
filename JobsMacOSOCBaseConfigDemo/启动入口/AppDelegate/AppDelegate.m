//
//  AppDelegate.m
//  JobsMacOSOC
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import "AppDelegate.h"

@implementation AppDelegate {
    NSWindow *_window;
}

- (void)applicationDidFinishLaunching:(NSNotification *)notification {
    JobsLabView *lab = [JobsLabView new];
    _window = NSWindow.initByLabContent(lab)
        .byTitle(@"JobsMacOSOC")
        .byCenter();
    [lab attachToWindow:_window];
    [_window makeKeyAndOrderFront:nil];
    if (@available(macOS 14.0, *)) {
        [NSApp activate];
    } else {
        [NSApp activateIgnoringOtherApps:YES];
    }
}

- (BOOL)applicationShouldHandleReopen:(NSApplication *)sender hasVisibleWindows:(BOOL)flag {
    if (_window.isMiniaturized) {
        [_window deminiaturize:nil];
    }
    [_window makeKeyAndOrderFront:nil];
    return NO;
}

- (BOOL)applicationShouldTerminateAfterLastWindowClosed:(NSApplication *)sender {
    return YES;
}

@end

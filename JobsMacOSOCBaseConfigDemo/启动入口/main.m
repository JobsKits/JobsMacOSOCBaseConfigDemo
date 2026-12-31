//
//  main.m
//  JobsMacOSOC
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import "AppDelegate.h"

int main(void) {
    @autoreleasepool {
        NSApplication *application = NSApplication.sharedApplication;
        /// NSApplication 对代理仅保留弱引用，需要跨越整个事件循环。
        __attribute__((objc_precise_lifetime)) AppDelegate *delegate = [AppDelegate new];
        application.delegate = delegate;
        [application run];
    };return 0;
}

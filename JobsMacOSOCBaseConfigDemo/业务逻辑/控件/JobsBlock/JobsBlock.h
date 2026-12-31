//
//  JobsBlock.h
//  JobsMacOSOC
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import <AppKit/AppKit.h>

NS_ASSUME_NONNULL_BEGIN

/// NSWindow
typedef NSWindow * _Nonnull (^JobsRetNSWindowByViewBlock)(NSView *view);
typedef NSWindow * _Nonnull (^JobsRetNSWindowByStringBlock)(NSString *title);
typedef NSWindow * _Nonnull (^JobsRetNSWindowBlock)(void);

/// NSTextField
typedef NSTextField * _Nonnull (^JobsRetNSTextFieldByStringBlock)(NSString *value);

NS_ASSUME_NONNULL_END

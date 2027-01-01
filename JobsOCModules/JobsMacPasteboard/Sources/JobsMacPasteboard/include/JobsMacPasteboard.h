//
//  JobsMacPasteboard.h
//  JobsMacPasteboard
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import <AppKit/AppKit.h>
#import "JobsMacPasteboardBlock.h"

NS_ASSUME_NONNULL_BEGIN

#ifndef Prop
#define Prop(s, ...) @property(nonatomic, s, ##__VA_ARGS__)
#endif

NS_SWIFT_UI_ACTOR
@interface JobsMacPasteboard : NSObject

- (instancetype)initWithBoard:(NSPasteboard *)board NS_DESIGNATED_INITIALIZER;
Prop(readonly) NSInteger changeCount;
Prop(copy, readonly) JobsMacReadTextBlock _Nonnull readText;
Prop(copy, readonly) JobsMacWriteTextBlock _Nonnull write;

@end

NS_ASSUME_NONNULL_END

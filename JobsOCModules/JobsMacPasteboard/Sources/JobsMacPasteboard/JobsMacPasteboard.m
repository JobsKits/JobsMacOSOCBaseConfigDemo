//
//  JobsMacPasteboard.m
//  JobsMacPasteboard
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import "JobsMacPasteboard.h"

@implementation JobsMacPasteboard {
    NSPasteboard *_board;
}

- (instancetype)init {
    return [self initWithBoard:NSPasteboard.generalPasteboard];
}

- (instancetype)initWithBoard:(NSPasteboard *)board {
    if (self = [super init]) {
        _board = board;
    };return self;
}

- (NSInteger)changeCount {
    return _board.changeCount;
}

- (JobsMacReadTextBlock _Nonnull)readText {
    NSPasteboard *board = _board;
    return ^NSString *{
        return [board stringForType:NSPasteboardTypeString];
    };
}

- (JobsMacWriteTextBlock _Nonnull)write {
    NSPasteboard *board = _board;
    return ^BOOL(NSString *text) {
        NSPasteboardItem *item = NSPasteboardItem.new;
        if (![item setString:text forType:NSPasteboardTypeString]) {
            return NO;
        }
        [board clearContents];
        return [board writeObjects:@[item]];
    };
}

@end

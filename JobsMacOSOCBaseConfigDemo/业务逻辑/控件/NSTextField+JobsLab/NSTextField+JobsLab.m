//
//  NSTextField+JobsLab.m
//  JobsMacOSOC
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import "NSTextField+JobsLab.h"

@implementation NSTextField (JobsLab)

+ (NSTextField *)jobsLabelWithFont:(NSFont *)font color:(NSColor *)color lines:(NSInteger)lines {
    NSTextField *label = [NSTextField wrappingLabelWithString:@""];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    label.font = font;
    label.textColor = color;
    label.maximumNumberOfLines = lines;
    label.lineBreakMode = lines == 1 ? NSLineBreakByTruncatingTail : NSLineBreakByWordWrapping;
    [label setContentCompressionResistancePriority:NSLayoutPriorityDefaultLow
                                   forOrientation:NSLayoutConstraintOrientationHorizontal];
    return label;
}

- (JobsRetNSTextFieldByStringBlock)byStringValue {
    return ^NSTextField *(NSString *value) {
        if (![self.stringValue isEqualToString:value]) {
            self.stringValue = value;
        };return self;
    };
}

- (JobsRetNSTextFieldByStringBlock)byToolTip {
    return ^NSTextField *(NSString *value) {
        self.toolTip = value;
        return self;
    };
}

@end

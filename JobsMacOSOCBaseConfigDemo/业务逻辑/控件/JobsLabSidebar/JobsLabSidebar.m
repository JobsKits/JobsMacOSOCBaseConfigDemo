//
//  JobsLabSidebar.m
//  JobsMacOSOC
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import "JobsLabSidebar.h"

@implementation JobsLabSidebar {
    JobsLabModel *_model;
    NSTextField *_section;
    NSBox *_highlight;
    NSButton *_rows[5];
    NSLayoutConstraint *_selectionTop;
}

- (instancetype)initWithModel:(JobsLabModel *)model {
    if (self = [super initWithFrame:NSZeroRect]) {
        _model = model;
        self.translatesAutoresizingMaskIntoConstraints = NO;
        self.blendingMode = NSVisualEffectBlendingModeBehindWindow;
        self.material = NSVisualEffectMaterialSidebar;
        [self buildNavigation];
    };return self;
}

- (void)buildNavigation {
    NSTextField *brand = [NSTextField jobsLabelWithFont:[NSFont boldSystemFontOfSize:23]
                                                 color:NSColor.labelColor
                                                 lines:1].byStringValue(@"Jobs");
    NSTextField *stack = [NSTextField jobsLabelWithFont:[NSFont systemFontOfSize:12]
                                                 color:NSColor.secondaryLabelColor
                                                 lines:1].byStringValue(@"AppKit · Objective-C");
    _section = [NSTextField jobsLabelWithFont:[NSFont systemFontOfSize:12 weight:NSFontWeightSemibold]
                                         color:NSColor.secondaryLabelColor
                                         lines:1];
    _highlight = jobsMakeSelectionBox();

    [self addSubview:brand];
    [self addSubview:stack];
    [self addSubview:_section];
    [self addSubview:_highlight];

    _selectionTop = [_highlight.topAnchor constraintEqualToAnchor:_section.bottomAnchor constant:10];
    [NSLayoutConstraint activateConstraints:@[
        [self.widthAnchor constraintEqualToConstant:208],
        [brand.leadingAnchor constraintEqualToAnchor:self.leadingAnchor constant:22],
        [brand.topAnchor constraintEqualToAnchor:self.topAnchor constant:24],
        [stack.leadingAnchor constraintEqualToAnchor:brand.leadingAnchor],
        [stack.topAnchor constraintEqualToAnchor:brand.bottomAnchor constant:2],
        [_section.leadingAnchor constraintEqualToAnchor:brand.leadingAnchor],
        [_section.topAnchor constraintEqualToAnchor:stack.bottomAnchor constant:32],
        [_section.trailingAnchor constraintEqualToAnchor:self.trailingAnchor constant:-12],
        [_highlight.leadingAnchor constraintEqualToAnchor:self.leadingAnchor constant:12],
        [_highlight.trailingAnchor constraintEqualToAnchor:self.trailingAnchor constant:-12],
        [_highlight.heightAnchor constraintEqualToConstant:36],
        _selectionTop
    ]];

    for (NSInteger index = 0; index < 5; index++) {
        NSButton *row = [NSButton buttonWithTitle:@""
                                           target:self
                                           action:@selector(pick:)];
        row.translatesAutoresizingMaskIntoConstraints = NO;
        row.bordered = NO;
        row.alignment = NSTextAlignmentLeft;
        row.imagePosition = NSImageLeading;
        row.imageHugsTitle = YES;
        row.image = [NSImage imageWithSystemSymbolName:[_model symbolAt:index]
                              accessibilityDescription:nil];
        row.tag = index;
        row.accessibilityIdentifier = [NSString stringWithFormat:@"lab.nav.%ld", (long)index];
        _rows[index] = row;
        [self addSubview:row];
        [NSLayoutConstraint activateConstraints:@[
            [row.leadingAnchor constraintEqualToAnchor:brand.leadingAnchor],
            [row.trailingAnchor constraintEqualToAnchor:_highlight.trailingAnchor constant:-6],
            [row.topAnchor constraintEqualToAnchor:_section.bottomAnchor constant:10 + 40 * index],
            [row.heightAnchor constraintEqualToAnchor:_highlight.heightAnchor]
        ]];
    }
}

- (void)refresh {
    _section.byStringValue(_model.sidebarTitle);
    _selectionTop.constant = 10 + 40 * _model.selected;
    for (NSInteger index = 0; index < 5; index++) {
        BOOL active = _model.selected == index;
        NSButton *row = _rows[index];
        NSString *title = [_model titleAt:index];
        row.title = [@"  " stringByAppendingString:title];
        row.accessibilityLabel = title;
        row.accessibilitySelected = active;
        row.font = [NSFont systemFontOfSize:14 weight:active ? NSFontWeightSemibold : NSFontWeightRegular];
        row.contentTintColor = active ? NSColor.controlAccentColor : NSColor.labelColor;
        row.toolTip = [NSString stringWithFormat:@"%@   ⌘%ld", title, (long)index + 1];
    }
}

- (void)pick:(NSButton *)sender {
    [_model select:sender.tag];
}

@end

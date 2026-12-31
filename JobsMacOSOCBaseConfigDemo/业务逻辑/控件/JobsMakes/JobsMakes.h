//
//  JobsMakes.h
//  JobsMacOSOC
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import <AppKit/AppKit.h>

NS_ASSUME_NONNULL_BEGIN

NS_INLINE NSBox *jobsMakeSelectionBox(void) {
    NSBox *box = [NSBox new];
    box.translatesAutoresizingMaskIntoConstraints = NO;
    box.boxType = NSBoxCustom;
    box.borderWidth = 0;
    box.cornerRadius = 9;
    box.fillColor = [NSColor.controlAccentColor colorWithAlphaComponent:0.18];
    return box;
}

NS_INLINE NSVisualEffectView *jobsMakeGlassBackground(void) {
    NSVisualEffectView *background = [NSVisualEffectView new];
    background.blendingMode = NSVisualEffectBlendingModeBehindWindow;
    background.material = NSVisualEffectMaterialUnderWindowBackground;
    background.state = NSVisualEffectStateActive;
    return background;
}

NS_INLINE NSScrollView *jobsMakeTextEditor(id<NSTextViewDelegate> delegate) {
    NSScrollView *scroll = [NSTextView scrollableTextView];
    scroll.borderType = NSBezelBorder;
    scroll.autohidesScrollers = YES;
    NSTextView *draft = scroll.documentView;
    draft.delegate = delegate;
    draft.richText = NO;
    draft.allowsUndo = YES;
    draft.font = [NSFont systemFontOfSize:14];
    draft.textContainerInset = NSMakeSize(5, 6);
    draft.automaticQuoteSubstitutionEnabled = NO;
    draft.automaticDashSubstitutionEnabled = NO;
    draft.accessibilityIdentifier = @"lab.draft";
    return scroll;
}

NS_ASSUME_NONNULL_END

//
//  JobsLabView.m
//  JobsMacOSOC
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import "JobsLabView.h"

@implementation JobsLabView {
    JobsLabModel *_model;
    JobsLabSidebar *_sidebar;
    NSVisualEffectView *_glass;
    NSTextField *_module;
    NSTextField *_title;
    NSTextField *_subtitle;
    NSTextField *_draftLabel;
    NSScrollView *_editor;
    NSTextView *_draft;
    JobsLabActions *_actions;
    NSTextField *_feedback;
    NSLayoutConstraint *_bridgeBottom;
    NSLayoutConstraint *_actionsAfterPreview;
    NSLayoutConstraint *_actionsAfterEditor;
}

- (instancetype)initWithFrame:(NSRect)frame {
    if (self = [super initWithFrame:frame]) {
        _model = [JobsLabModel new];
        [self buildContent];
        [self constrainContent];
    };return self;
}

- (void)attachToWindow:(NSWindow *)window {
    __weak typeof(self) owner = self;
    _model.onChange = ^{
        [owner refresh];
    };
    [_model attachToWindow:window];
    [self refresh];
}

- (void)buildContent {
    _sidebar = [[JobsLabSidebar alloc] initWithModel:_model];
    _glass = jobsMakeGlassBackground();
    _actions = [[JobsLabActions alloc] initWithModel:_model];

    NSColor *secondary = NSColor.secondaryLabelColor;
    _module = [NSTextField jobsLabelWithFont:[NSFont monospacedSystemFontOfSize:12 weight:NSFontWeightMedium]
                                       color:secondary
                                       lines:1];
    _title = [NSTextField jobsLabelWithFont:[NSFont boldSystemFontOfSize:28]
                                      color:NSColor.labelColor
                                      lines:1];
    _subtitle = [NSTextField jobsLabelWithFont:[NSFont systemFontOfSize:14] color:secondary lines:3];
    _draftLabel = [NSTextField jobsLabelWithFont:[NSFont systemFontOfSize:13 weight:NSFontWeightSemibold]
                                           color:NSColor.labelColor
                                           lines:1];
    _feedback = [NSTextField jobsLabelWithFont:[NSFont systemFontOfSize:13] color:secondary lines:3];
    _feedback.selectable = YES;
    _feedback.accessibilityIdentifier = @"lab.feedback";

    /// 局部编辑器只接收纯文本，换页或切换语言时复用同一文本系统。
    _editor = jobsMakeTextEditor(self);
    _draft = _editor.documentView;

    NSArray<NSView *> *contents = @[_glass, _sidebar, _module, _model.preferenceBar,
                                   _title, _subtitle, _model.previewView, _draftLabel,
                                   _editor, _actions, _feedback];
    for (NSView *view in contents) {
        view.translatesAutoresizingMaskIntoConstraints = NO;
        [self addSubview:view];
    }
}

- (void)constrainContent {
    NSView *bar = _model.preferenceBar;
    NSView *preview = _model.previewView;
    NSLayoutConstraint *previewHeight = [preview.heightAnchor constraintEqualToConstant:184];
    previewHeight.priority = NSLayoutPriorityWindowSizeStayPut - 2;
    NSLayoutConstraint *editorHeight = [_editor.heightAnchor constraintEqualToConstant:76];
    editorHeight.priority = NSLayoutPriorityWindowSizeStayPut - 1;
    _bridgeBottom = [preview.bottomAnchor constraintEqualToAnchor:self.bottomAnchor constant:-20];
    _actionsAfterEditor = [_actions.topAnchor constraintEqualToAnchor:_editor.bottomAnchor constant:16];
    _actionsAfterPreview = [_actions.topAnchor constraintEqualToAnchor:preview.bottomAnchor constant:22];

    [NSLayoutConstraint activateConstraints:@[
        [self.widthAnchor constraintGreaterThanOrEqualToConstant:790],
        [self.heightAnchor constraintGreaterThanOrEqualToConstant:550],
        [_sidebar.leadingAnchor constraintEqualToAnchor:self.leadingAnchor],
        [_sidebar.topAnchor constraintEqualToAnchor:self.topAnchor],
        [_sidebar.bottomAnchor constraintEqualToAnchor:self.bottomAnchor],
        [_glass.leadingAnchor constraintEqualToAnchor:_sidebar.trailingAnchor],
        [_glass.trailingAnchor constraintEqualToAnchor:self.trailingAnchor],
        [_glass.topAnchor constraintEqualToAnchor:self.topAnchor],
        [_glass.bottomAnchor constraintEqualToAnchor:self.bottomAnchor],
        [bar.topAnchor constraintEqualToAnchor:self.topAnchor constant:20],
        [bar.trailingAnchor constraintEqualToAnchor:self.trailingAnchor constant:-28],
        [bar.heightAnchor constraintEqualToConstant:32],
        [_module.leadingAnchor constraintEqualToAnchor:_title.leadingAnchor],
        [_module.centerYAnchor constraintEqualToAnchor:bar.centerYAnchor],
        [_module.trailingAnchor constraintLessThanOrEqualToAnchor:bar.leadingAnchor constant:-10],
        [_title.topAnchor constraintEqualToAnchor:bar.bottomAnchor constant:22],
        [_subtitle.topAnchor constraintEqualToAnchor:_title.bottomAnchor constant:5],
        [preview.topAnchor constraintEqualToAnchor:_subtitle.bottomAnchor constant:18],
        [preview.heightAnchor constraintGreaterThanOrEqualToConstant:128],
        previewHeight,
        [_draftLabel.topAnchor constraintEqualToAnchor:preview.bottomAnchor constant:16],
        [_editor.topAnchor constraintEqualToAnchor:_draftLabel.bottomAnchor constant:6],
        [_editor.heightAnchor constraintGreaterThanOrEqualToConstant:42],
        editorHeight,
        [_feedback.topAnchor constraintEqualToAnchor:_actions.bottomAnchor constant:14],
        [_feedback.bottomAnchor constraintLessThanOrEqualToAnchor:self.bottomAnchor constant:-16]
    ]];

    for (NSView *view in @[_title, _subtitle, preview, _draftLabel, _editor, _actions, _feedback]) {
        [NSLayoutConstraint activateConstraints:@[
            [view.leadingAnchor constraintEqualToAnchor:_sidebar.trailingAnchor constant:28],
            [view.trailingAnchor constraintEqualToAnchor:bar.trailingAnchor]
        ]];
    }
}

- (void)refresh {
    NSInteger selected = _model.selected;
    _glass.hidden = !_model.usesGlass;
    [_sidebar refresh];
    _module.byStringValue([_model moduleAt:selected]);
    _title.byStringValue([_model titleAt:selected]);
    _subtitle.byStringValue(_model.subtitle);
    _draftLabel.byStringValue(_model.draftLabel);
    _draft.accessibilityLabel = _model.draftLabel;
    if (![_draft.string isEqualToString:_model.draft]) {
        _draft.string = _model.draft;
    }

    BOOL editing = selected == 1 || selected == 2;
    if (!editing && self.window.firstResponder == _draft) {
        [self.window makeFirstResponder:nil];
    }
    _draftLabel.hidden = !editing;
    _editor.hidden = !editing;
    _actions.hidden = _model.isBridge;
    _feedback.hidden = _model.isBridge;
    if (_model.isBridge) {
        _actionsAfterEditor.active = NO;
        _actionsAfterPreview.active = NO;
        _bridgeBottom.active = YES;
    } else if (editing) {
        _bridgeBottom.active = NO;
        _actionsAfterPreview.active = NO;
        _actionsAfterEditor.active = YES;
    } else {
        _bridgeBottom.active = NO;
        _actionsAfterEditor.active = NO;
        _actionsAfterPreview.active = YES;
    }
    [_actions refresh];
    _feedback.byStringValue(_model.feedback)
        .byToolTip(_model.feedback);
}

- (void)textDidChange:(NSNotification *)notification {
    _model.draft = _draft.string;
}

@end

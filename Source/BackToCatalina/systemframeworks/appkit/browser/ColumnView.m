//
//  ColumnView.m
//  BackToCatalina
//
//  Created by ittrgrey on 21/11/2026.
//

#include "../../../shared/CommonDef.h"
#include "../../../shared/ZKSwizzle.h"
#include <AppKit/AppKit.h>

@interface _NSBrowserColumnView : NSScrollView @end
hook(_NSBrowserColumnView)

- (void)tile {
    ZKOrig(void);

    if (!isTahoeOrLater) return;

    NSWindow *window = [(NSView *)self window];
    NSView *contentView = window.contentView;
    if (!window || !contentView) return;

    CGFloat expectedTop = NSHeight(contentView.bounds) - NSMaxY(window.contentLayoutRect);
    if (expectedTop < 0) expectedTop = 0;

    NSEdgeInsets insets = [(NSScrollView *)self contentInsets];
    if (fabs(insets.top - expectedTop) > 0.5) {
        insets.top = expectedTop;
        [(NSScrollView *)self setContentInsets:insets];
    }
}

endhook

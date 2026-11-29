//
//  DecorationView.m
//  BackToCatalina
//
//  Created by ittrgrey on 20/11/2026.
//

#include <AppKit/AppKit.h>
#include "../../../shared/ZKSwizzle.h"

hook(_NSTitlebarDecorationView)

// We don't make any changes to the window, we just need it for accessing whether we have a toolbar or not
- (NSWindow*)window {
    return ZKOrig(NSWindow*);
}

// Restore original behaviour - drawn UNLESS the titlebar is transparent
- (void)setDrawsBottomSeparator:(BOOL)shouldDraw {
    return ZKOrig(void, ![[self window] titlebarAppearsTransparent]);
}

// This brings back the old bottom separator - we just have to eliminate the "new" separator style elsewhere, in NSWindow
- (void)_updateBottomSeparatorLayer {
    // Just returning here brings it back for most window frame designs...
    return;
}

endhook

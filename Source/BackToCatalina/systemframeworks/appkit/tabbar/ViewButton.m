//
//  ViewButton.m
//  BackToCatalina
//
//  Created by ittrgrey on 21/11/2026.
//

#include <AppKit/AppKit.h>
#include "../../../shared/ZKSwizzle.h"

hook(NSTabBarViewButton)

- (BOOL)isOpaque {
    // Unhide the top border view
    NSView* topBorderView = ZKHookIvar(self, NSView*, "_topBorderView");
    topBorderView.hidden = NO;
    
    // Return our original value since, well, we don't actually need to change the function output :P
    return ZKOrig(BOOL);
}

endhook

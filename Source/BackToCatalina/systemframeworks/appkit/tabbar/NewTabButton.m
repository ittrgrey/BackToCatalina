//
//  NewTabButton.m
//  BackToCatalina
//
//  Created by ittrgrey on 21/11/2026.
//

#include <AppKit/AppKit.h>
#include "../../../shared/ZKSwizzle.h"

hook(NSTabBarNewTabButton)

- (CGRect)frame {
    CGRect frame = ZKOrig(CGRect);
    
    // Restore the original width used in Catalina
    frame.size.width = 24;
    
    // Return the frame
    return frame;
}

endhook

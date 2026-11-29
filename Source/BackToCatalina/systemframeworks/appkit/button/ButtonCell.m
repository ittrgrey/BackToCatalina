//
//  ButtonCell.m
//  BackToCatalina
//
//  Created by ittrgrey on 20/11/2026.
//

#include <AppKit/AppKit.h>
#include "../../../shared/ZKSwizzle.h"

hook(NSButtonCell)

// Voice Memos Edit button
- (BOOL)_shouldUseTextAppearanceInToolbar {
    return NO;
}

- (void)setControlSize:(NSControlSize)controlSize {
    // NSControlSizeLarge did not exist prior to macOS 11
    if (controlSize == NSControlSizeLarge) controlSize = NSControlSizeRegular;
    
    return ZKOrig(void, controlSize);
}

endhook

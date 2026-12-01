//
//  AlertPanel.m
//  BackToCatalina
//
//  Created by ittrgrey on 01/12/2026.
//

#include "../../../shared/CommonDef.h"
#include "../../../shared/ZKSwizzle.h"
#include <AppKit/AppKit.h>

hook(_NSAlertPanel)

- (void)setFrame:(NSRect)frameRect display:(BOOL)flag {
    if (![(id)self isSheet]) {
        frameRect.size.height -= 22.0;
    }
    
    return ZKOrig(void, frameRect, flag);
}

endhook

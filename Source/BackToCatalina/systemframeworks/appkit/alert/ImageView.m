//
//  ImageView.m
//  BackToCatalina
//
//  Created by ittrgrey on 01/12/2026.
//

#include "../../../shared/CommonDef.h"
#include "../../../shared/ZKSwizzle.h"
#include <AppKit/AppKit.h>

hook(_NSAlertImageView)

- (void)setFrame:(CGRect)frame {
    if (![[(id)self window] isSheet]) {
        frame.origin.y -= 15;
    }
    
    return ZKOrig(void, frame);
}

endhook

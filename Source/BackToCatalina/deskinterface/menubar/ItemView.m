//
//  ItemView.m
//  BackToCatalina
//
//  Created by ittrgrey on 15/10/2026.
//

#include "../../shared/CommonDef.h"
#include "../../shared/ZKSwizzle.h"
#include <AppKit/AppKit.h>

@interface NSMenuBarItemView : NSView
- (id)_cachedLine;
- (double)_cachedLineWidth;
- (BOOL)_isAppleMenu;
@end

#if 1
hook(NSMenuBarItemView)
// We need black text here...
- (NSAppearance*)appearance {
    // TODO: Make this inverted relative to the current light/dark state...
    // At least, when implementing the dark theme version
    return [NSAppearance appearanceNamed:NSAppearanceNameAqua];
}

- (BOOL)_imageAllowsTinting {
    return YES;
}

- (id)_applicableTitle {
    if ([(NSMenuBarItemView*)self _isAppleMenu]) {
        return nil;
    }
    
    return ZKOrig(id);
}

- (BOOL)_usesDarkTheme {
    return NO;
}
//
//- (CGRect)_titleFieldFrameRect {
//    CGRect orig = ZKOrig(CGRect);
//    orig.origin.x -= 4;
//    return orig;
//}
//
//#define REDUC 8
//#define ORIGIN (REDUC / 2)
//
//// Shrink the boxes
//- (void)setFrame:(CGRect)frame {
//    frame.size.width -= 8;
//    frame.size.height = 21;
//    return ZKOrig(void, frame);
//}
//
//// Adjust text rectangle drawing
//- (void)drawRect:(CGRect)rect {
//    rect.origin.x -= ORIGIN;
//    return ZKOrig(void, rect);
//}

//// Adjust image drawing
//- (CGPoint)_imageViewOriginPointForSize:(CGSize)size {
//    CGPoint orig = ZKOrig(CGPoint, size);
//    
//    orig.x -= ORIGIN;
//    return orig;
//}

// OS X Cheetah: 21pt
// macOS Big Sur: 24pt
// macOS Tahoe: 24pt solarium off, 30pt solarium on(?)
//- (CGRect)frame {
//    CGRect orig = ZKOrig(CGRect);
//    orig.size.height = 21;
//    return orig;
//}

//
//- (void)setFrame:(CGRect)frame {
//    frame.size.height = 21;
//    return ZKOrig(void, frame);
//}

endhook

#endif

//
hook(NSMenuBarPresentationInstance)
//
//+ (_Bool)_isMenuBarTransparencyEnabled {
//    return NO;
//}

//
//+ (BOOL)_isScreenPointInMenuBar:(CGPoint)bar {
//    bar.y = 21;
//    return ZKOrig(BOOL, bar);
//}


endhook
//
hook(NSCGSDisplay)
- (double)revealedMenuBarHeight {
    return MIN(ZKOrig(double), 22.0);
}

endhook
//
//hook(NSMenu)
//+ (double)_revealedMenuBarHeight {
//    return MIN(ZKOrig(double), 21.0);
//}
//endhook

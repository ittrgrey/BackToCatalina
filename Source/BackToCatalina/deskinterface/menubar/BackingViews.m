//
//  test.m
//  BackToCatalina
//
//  Created by ittrgrey on 15/10/2026.
//

#include "CommonDef.h"
#include "ZKSwizzle.h"
#include <AppKit/AppKit.h>

@interface NSMenuBarRepresentation : NSResponder <NSObject> {
    /* instance variables */
    NSMutableArray *_backingViews;
    NSObject *_delegate;
    NSMutableArray *_itemWidthsExcludingExtras;
    NSMutableArray *_itemOffsets;
    NSMutableSet *_truncatedViewIndices;
    NSMutableArray *_scheduledOperations;
    double _leadingInset;
    CGRect _apertureFrame;
    long long _numberOfArrangedViews;
    long long _numberOfBackingViews;
    long long _numberOfPendingEndUpdatesCalls;
    long long _lastViewIndexBeforeNotch;
    long long _lastVisibleViewIndex;
    long long _firstTruncatedView;
    double _occupiedWidth;
    double _maxUsableWidth;
    BOOL _isMagicAppleMenuPositionedFirst;
    BOOL _hasPendingLayoutChanges;
    BOOL _hasMenusAfterNotch;
    BOOL _prefersMinJustification;
    BOOL _prefersCondensedFont;
    BOOL _prefersReducedFontSize;
}
@end

#if 1
hook(NSMenuBarRepresentation)

// So here we basically restore the "tinting" that Yosemite-Catalina would apply to the menu bar depending on the background tone
- (NSView*)_rootBackingView {
    NSView* orig = ZKOrig(NSView*);
    NSMutableArray *_backingViews = [self valueForKey:@"_backingViews"];
    
    //[self setValue:[NSNumber numberWithBool:NO] forKey:@"_prefersReducedFontSize"];
    
    // LIGHTER WALLPAPERS
    if (![[_backingViews[1] layer] contents]) {
        [_backingViews[1] layer].backgroundColor = [NSColor colorWithWhite:1 alpha:.5].CGColor;
        [_backingViews[1] layer].compositingFilter = @"darkenBlendMode";
    }
    
    // DARKER WALLPAPERS
    if (![[_backingViews[0] layer] contents]) {
        [_backingViews[0] layer].backgroundColor = [NSColor colorWithWhite:1 alpha:.5].CGColor;
        [_backingViews[0] layer].compositingFilter = @"darkenBlendMode";
    }
    
    return orig;
}
endhook

#endif
hook(NSScreen)
- (double)_layoutMenuBarHeight {
    return MIN(ZKOrig(double), 22.0);
}

- (double)_restingMenuBarHeight {
    return MIN(ZKOrig(double), 22.0);
}

- (double)_revealedMenuBarHeight {
    return MIN(ZKOrig(double), 22.0);
}

- (double)_layoutForcingRevealedMenuBarHeight {
    return MIN(ZKOrig(double), 22.0);
}
endhook

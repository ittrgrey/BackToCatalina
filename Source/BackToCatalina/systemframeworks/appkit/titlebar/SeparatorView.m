//
//  SeparatorView.m
//  BackToCatalina
//
//  Created by ittrgrey on 20/11/2026.
//

#include <AppKit/AppKit.h>
#include "../../../shared/ZKSwizzle.h"

hook(NSTitlebarSeparatorView)

// NSTitlebarSeparatorStyle was added in Big Sur
// So we eliminate it
- (void)setType:(NSTitlebarSeparatorStyle)type {
    return ZKOrig(void, NSTitlebarSeparatorStyleNone);
}

endhook

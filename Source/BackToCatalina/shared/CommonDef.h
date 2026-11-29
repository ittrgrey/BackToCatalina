//
//  CommonDef.h
//  BackToCatalina
//
//  Created by ittrgrey on 06/07/2026.
//

#pragma once

// Comment out to use the system-included appearance bundle...
#define APPLY_BUNDLE

// Uncomment this to temporarily disable loading any changes for debugging purposes...
//#define DEBUG_DISABLE

// Uncomment to use 10.10 Yosemite characteristics, largely within Catalina's design
//#define APPLY_SYRAH

#include <Foundation/Foundation.h>

extern NSBundle* carBundle;
extern BOOL isTahoeOrLater;
extern BOOL isGoldenGateOrLater;
extern BOOL isSafari27OrLater;
extern BOOL isPhotos;

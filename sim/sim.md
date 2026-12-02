SUMMARY: PASS. launched, still running, crash reports 0, steps 10 ok / 0 failed, expects 0 passed / 0 failed

app: com.duckyisc00l.spongemassacre (SpongeMassacre)
simulator: iPhone 17 A6703320-223E-45AD-9A81-05D07BD09591
Mach-O 64-bit executable x86_64
com.duckyisc00l.spongemassacre: 7544
launched (try 1)
## input steps
input tool: axe 1.6.0
screen: 402x874 points (steps may give X and Y in points or as 50%)
shot a0-launch
tap 2% 98%
shot a1-menu
hold 63% 50% 0.3s
hold 2% 98% 0.2s
shot b-story
hold 13% 62.5% 0.3s
shot c-controls
hold 13% 50% 0.3s
shot c2-loading
shot d-game
shot d2-game
hold 28% 14.3% 3.0s
shot e-walked
swipe 60%,70% -> 60%,55%
shot f-looked
hold 44% 87.6% 0.3s
shot g-torch
hold 20% 87% 0.3s
shot h-shot
hold 28% 14.3% 4.0s
shot i-walked2
recording: sim-steps.mp4, sim-steps.gif, sim-sheet.png (contact sheet; frames: 24 from recording)
RESULT: still running after 40s
/Users/runner/work/sponge-massacre-ios/sponge-massacre-ios/out/sim/app-game-log.txt
/Users/runner/work/sponge-massacre-ios/sponge-massacre-ios/out/sim/app-godot.log
## first distinct errors (app output, then system log)
sim-console.log:3: objc[7544]: Class AKAlertImageURLProvider is implemented in both /Library/Developer/CoreSimulator/Volumes/iOS_23F77/Library/Developer/CoreSimulator/Profiles/Runtimes/iOS 26.5.simruntime/Contents/Resources/RuntimeRoot/System/Library/PrivateFrameworks/AuthKit.framework/AuthKit (0x12a962f40) and /Library/Developer/CoreSimulator/Volumes/iOS_23F77/Library/Developer/CoreSimulator/Profiles/Runtimes/iOS 2
sim-console.log:4: objc[7544]: Class AKBiometricRatchetUtility is implemented in both /Library/Developer/CoreSimulator/Volumes/iOS_23F77/Library/Developer/CoreSimulator/Profiles/Runtimes/iOS 26.5.simruntime/Contents/Resources/RuntimeRoot/System/Library/PrivateFrameworks/AuthKit.framework/AuthKit (0x12a964f48) and /Library/Developer/CoreSimulator/Volumes/iOS_23F77/Library/Developer/CoreSimulator/Profiles/Runtimes/iOS
sim-console.log:5: objc[7544]: Class UIAccessibilityLoaderWebShared is implemented in both /Library/Developer/CoreSimulator/Volumes/iOS_23F77/Library/Developer/CoreSimulator/Profiles/Runtimes/iOS 26.5.simruntime/Contents/Resources/RuntimeRoot/System/Library/AccessibilityBundles/WebCore.axbundle/WebCore (0x1c29c2328) and /Library/Developer/CoreSimulator/Volumes/iOS_23F77/Library/Developer/CoreSimulator/Profiles/Runti
## last lines of the app's output
2026-12-02 16:01:21.212 SpongeMassacre[7544:27838] Warning: Unable to create restoration in progress marker file
2026-12-02 16:01:30.046 SpongeMassacre[7544:27838] Setting up an OpenGL ES 3.0 context.
objc[7544]: Class AKAlertImageURLProvider is implemented in both /Library/Developer/CoreSimulator/Volumes/iOS_23F77/Library/Developer/CoreSimulator/Profiles/Runtimes/iOS 26.5.simruntime/Contents/Resources/RuntimeRoot/System/Library/PrivateFrameworks/AuthKit.framework/AuthKit (0x12a962f40) and /Library/Developer/CoreSimulator/Volumes/iOS_23F77/Library/Developer/CoreSimulator/Profiles/Runtimes/iOS 26.5.simruntime/Contents/Resources/RuntimeRoot/System/Library/PrivateFrameworks/AuthKitUI.framework/AuthKitUI (0x19b432170). This may cause spurious casting failures and mysterious crashes. One of the duplicates must be removed or renamed.
objc[7544]: Class AKBiometricRatchetUtility is implemented in both /Library/Developer/CoreSimulator/Volumes/iOS_23F77/Library/Developer/CoreSimulator/Profiles/Runtimes/iOS 26.5.simruntime/Contents/Resources/RuntimeRoot/System/Library/PrivateFrameworks/AuthKit.framework/AuthKit (0x12a964f48) and /Library/Developer/CoreSimulator/Volumes/iOS_23F77/Library/Developer/CoreSimulator/Profiles/Runtimes/iOS 26.5.simruntime/Contents/Resources/RuntimeRoot/System/Library/PrivateFrameworks/AuthKitUI.framework/AuthKitUI (0x19b4321e8). This may cause spurious casting failures and mysterious crashes. One of the duplicates must be removed or renamed.
objc[7544]: Class UIAccessibilityLoaderWebShared is implemented in both /Library/Developer/CoreSimulator/Volumes/iOS_23F77/Library/Developer/CoreSimulator/Profiles/Runtimes/iOS 26.5.simruntime/Contents/Resources/RuntimeRoot/System/Library/AccessibilityBundles/WebCore.axbundle/WebCore (0x1c29c2328) and /Library/Developer/CoreSimulator/Volumes/iOS_23F77/Library/Developer/CoreSimulator/Profiles/Runtimes/iOS 26.5.simruntime/Contents/Resources/RuntimeRoot/System/Library/AccessibilityBundles/WebKit.axbundle/WebKit (0x1c2af2398). This may cause spurious casting failures and mysterious crashes. One of the duplicates must be removed or renamed.
## app's system log (last lines, full in sim-applog.log)

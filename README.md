# Well

Well is a private, offline moment journal for iPhone. Write short entries, dictate them with speech recognition, search and rename saved conversations. It uses UIKit, AppDelegate only, and a monochrome frosted card interface. No AI or network service is used.

The Xcode project targets iOS 12.0 and arm64. Apple lists Xcode 15.4 as supporting iOS 12 deployment targets. Xcode 16.4 and later require an iOS 15 minimum deployment target. Codemagic has retired its Xcode 15.4 build image, so its current hosted Xcode images cannot build this iOS 12 target. Use an environment with Xcode 15.4 to compile this project for iPhone 6.

Open `Well.xcodeproj`, choose a signing team if building for a device, then build. The unsigned app may be built without signing for simulator or repackaged for local sideload workflows.

`codemagic.yaml` records the hosted workflow configuration that was tried. It selects Xcode 16.4, which cannot compile the iOS 12 deployment target; the workflow is therefore not a working iPhone 6 build path. The source project itself remains configured for iOS 12.0.

# Well

Well is a private, offline moment journal for iPhone. Write short entries, dictate them with speech recognition, search and rename saved conversations. It uses UIKit, AppDelegate only, and a monochrome frosted card interface. No AI or network service is used.

The Xcode project targets iOS 12.0 and arm64. Build with an Xcode version that still supports iOS 12 deployment targets, such as Xcode 15.4. Xcode versions in current Codemagic hosted images may enforce a newer minimum target.

Open `Well.xcodeproj`, choose a signing team if building for a device, then build. The unsigned app may be built without signing for simulator or repackaged for local sideload workflows.

Codemagic workflow: `codemagic.yaml`. It uses Xcode 16.4 and builds an unsigned IPA with the project deployment target of iOS 12.0. The archive must be signed before installation on a physical iPhone.

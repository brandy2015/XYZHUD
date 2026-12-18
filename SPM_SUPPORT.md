# XYZHUD — SPM support

<!-- SPM-SUPPORT-BEGIN -->
## Swift Package Manager / SPM 支持

- iOS / iPadOS 18.0+; Swift 6 language mode; Swift tools 6.2+.
- Verified: Xcode 27.3, Swift 6.4.4, iOS 27.3 SDK, generic iOS Simulator build targeting iOS 18.0, including nine-package joint build on 2026-12-18.
- Branch: `main` (not a stable release tag).
- Xcode: File > Add Package Dependencies > `https://github.com/brandy2015/XYZHUD.git` > Branch `main` > product `XYZHUD`.
- Swift package dependency: `.package(url: "https://github.com/brandy2015/XYZHUD.git", branch: "main")`.
- Target dependency: `.product(name: "XYZHUD", package: "XYZHUD")`.
- Import: `import XYZHUD`.
- Do not link the CocoaPods copy of this package or its shared dependencies alongside SPM. Keep application Package.resolved under version control.
- The iOS 18 runtime and physical devices have not been verified. See [SPM support](SPM_SUPPORT.md).
<!-- SPM-SUPPORT-END -->

## Manifest / 依赖与资源声明

```swift
// swift-tools-version: 6.2
import PackageDescription
let package = Package(
    name: "XYZHUD",
    platforms: [.iOS(.v18)],
    products: [.library(name: "XYZHUD", targets: ["XYZHUD"])],
    dependencies: [.package(url: "https://github.com/marmelroy/Localize-Swift.git", exact: "3.2.0")],
    targets: [.target(name: "XYZHUD", dependencies: [.product(name: "Localize_Swift", package: "Localize-Swift")], path: "XYZHUD/Source", exclude: [".DS_Store", "PopupWindow/PopupWindow.h", "SwiftEntryKit/LICENSE", "SwiftEntryKit/README.md"], resources: [.process("Resources/HUDAssets.xcassets"), .process("Custom/Popup/DemoPopupView.xib"), .process("SwiftEntry_PodNeed/Presets/Samples/ExampleNavigationController/ContactsViewController.xib"), .process("SwiftEntry_PodNeed/Presets/Samples/ExampleNavigationController/DescriptionViewController.xib"), .process("SwiftEntry_PodNeed/Presets/Samples/NibExampleView/NibExampleView.xib")], swiftSettings: [.defaultIsolation(MainActor.self)])],
    swiftLanguageModes: [.v6]
)
```

## Verification / 验证

Run `swift package dump-package` to inspect the manifest. Build an iOS consumer with `xcodebuild -scheme <consumer-scheme> -destination 'generic/platform=iOS Simulator' IPHONEOS_DEPLOYMENT_TARGET=18.0 build`. UIKit packages are not validated by macOS `swift build`. Test public APIs, resource loading and device permissions in the consuming app.

## Migration / 迁移

Remove overlapping Pods only after mapping the dependency graph; preserve the original lockfile and use a separate migration branch. Do not raise the application deployment target without approval.

## Distribution policy

Only SwiftPM on `main` is maintained. Prior CocoaPods releases and tags are unchanged; [pre-cutover source](https://github.com/brandy2015/XYZHUD/tree/61e99abd5e4cd2585cf2ef3722972d3f30561812). No CocoaPods release is part of this cutover.

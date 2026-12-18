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

// swift-tools-version: 5.9
import PackageDescription

// Google ships ML Kit for iOS only as CocoaPods (see googlesamples/mlkit#821).
// d-date/google-mlkit-swiftpm repackages the official pods as XCFrameworks.
// Pin it exactly: its binary targets are checksummed per release, and the
// podspec below must stay on the same upstream ML Kit version.
let package = Package(
    name: "PantristCapacitorMlkitBarcodeTextScanner",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "PantristCapacitorMlkitBarcodeTextScanner",
            targets: ["BarcodeScannerPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/d-date/google-mlkit-swiftpm.git", exact: "9.0.4")
    ],
    targets: [
        .target(
            name: "BarcodeScannerPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "MLKitBarcodeScanning", package: "google-mlkit-swiftpm"),
                .product(name: "MLKitTextRecognition", package: "google-mlkit-swiftpm")
            ],
            path: "ios/Sources/BarcodeScannerPlugin",
            // ML Kit registers classes through Objective-C categories in static archives.
            linkerSettings: [.unsafeFlags(["-ObjC"])])
    ]
)

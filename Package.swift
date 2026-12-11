// swift-tools-version: 5.9
// SmartCapture SDK for iOS 1.8.1. The frameworks download from GBG Developer Packages (packages.gbg.com), which needs
// your client ID and secret in ~/.netrc.
import PackageDescription

let package = Package(
    name: "SmartCapture",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "SmartCaptureDocument", targets: ["SmartCaptureDocumentDependencies"]),
        .library(name: "SmartCaptureFace", targets: ["SmartCaptureFaceDependencies"]),
        .library(name: "SmartCaptureNFC", targets: ["SmartCaptureNFCDependencies"]),
    ],
    dependencies: [
        .package(url: "https://github.com/krzyzanowskim/OpenSSL.git", exact: "3.6.3000"),
        .package(url: "https://github.com/airbnb/lottie-spm.git", exact: "4.6.0"),
    ],
    targets: [
        .target(name: "SmartCaptureDocumentDependencies", dependencies: ["Document", "IDSCamera", .product(name: "Lottie", package: "lottie-spm")], path: "Sources/SmartCaptureDocumentDependencies"),
        .target(name: "SmartCaptureFaceDependencies", dependencies: ["FaceCamera", "IDLiveFaceCamera", "IDLiveFaceIAD"], path: "Sources/SmartCaptureFaceDependencies"),
        .target(name: "SmartCaptureNFCDependencies", dependencies: ["OzoneNFC", .product(name: "OpenSSL", package: "OpenSSL")], path: "Sources/SmartCaptureNFCDependencies"),
        .binaryTarget(
            name: "Document",
            url: "https://packages.gbg.com/sdk/ios/smartcapture/1.8.1/Document.xcframework.zip",
            checksum: "09bdfb2ceda21b6a1df26f7dfe01b087b0475b59736a826688c4e77f0d4832a9"
        ),
        .binaryTarget(
            name: "IDSCamera",
            url: "https://packages.gbg.com/sdk/ios/smartcapture/1.8.1/IDSCamera.xcframework.zip",
            checksum: "16037990c9cb2c5cd1e2625f9342793510caf8e4e5645ed2cea1a5d31bb849ba"
        ),
        .binaryTarget(
            name: "FaceCamera",
            url: "https://packages.gbg.com/sdk/ios/smartcapture/1.8.1/FaceCamera.xcframework.zip",
            checksum: "b5325d5905d4b21a1e9279c459deddd3d26a14c0fc304c94e708f381e4b5641a"
        ),
        .binaryTarget(
            name: "IDLiveFaceCamera",
            url: "https://packages.gbg.com/sdk/ios/smartcapture/1.8.1/IDLiveFaceCamera.xcframework.zip",
            checksum: "027c15479e796e07cfa95d445addfc1f148731fd7af890244d6bef755bdd68e6"
        ),
        .binaryTarget(
            name: "IDLiveFaceIAD",
            url: "https://packages.gbg.com/sdk/ios/smartcapture/1.8.1/IDLiveFaceIAD.xcframework.zip",
            checksum: "21d07d6953f3c1f09b26fedec5072761503b11dd18b9b8a29183778bab09afc0"
        ),
        .binaryTarget(
            name: "OzoneNFC",
            url: "https://packages.gbg.com/sdk/ios/smartcapture/1.8.1/OzoneNFC.xcframework.zip",
            checksum: "4c67460ccf9a10e2838addad6c65785b27a575d33350d8d909f766031736805f"
        ),
    ]
)

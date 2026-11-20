// swift-tools-version: 5.9
// SmartCapture SDK for iOS. The frameworks download from GBG Developer Packages, which needs your client ID and
// secret in ~/.netrc. SmartCapture iOS 1.7.0.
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
            url: "https://dev.packages.gbg.com/sdk/ios/smartcapture/1.7.0/Document.xcframework.zip",
            checksum: "f663329501210a38d784a44bd91835a1855045059ec872354f7ae4afcd0af969"
        ),
        .binaryTarget(
            name: "IDSCamera",
            url: "https://dev.packages.gbg.com/sdk/ios/smartcapture/1.7.0/IDSCamera.xcframework.zip",
            checksum: "a7917da6035efc981ef61de1d623f02c566dcf12c6cb438ea6fc14265b0e2625"
        ),
        .binaryTarget(
            name: "FaceCamera",
            url: "https://dev.packages.gbg.com/sdk/ios/smartcapture/1.7.0/FaceCamera.xcframework.zip",
            checksum: "9879989a1e4cdc70dbb275dd5608da79dc6427363d702ed702a32cf1cdf0f1ee"
        ),
        .binaryTarget(
            name: "IDLiveFaceCamera",
            url: "https://dev.packages.gbg.com/sdk/ios/smartcapture/1.7.0/IDLiveFaceCamera.xcframework.zip",
            checksum: "134cd155f90eee0aeaa9a83566328f185fa3c64ca44474f045c84aab37de6fd6"
        ),
        .binaryTarget(
            name: "IDLiveFaceIAD",
            url: "https://dev.packages.gbg.com/sdk/ios/smartcapture/1.7.0/IDLiveFaceIAD.xcframework.zip",
            checksum: "c9b679a0bd16c297df87c6b70d3682e895240a1402c8fecfb51ce4ce67be57c7"
        ),
        .binaryTarget(
            name: "OzoneNFC",
            url: "https://dev.packages.gbg.com/sdk/ios/smartcapture/1.7.0/OzoneNFC.xcframework.zip",
            checksum: "ec12f4c86e63d66afb799810e39131a68f6138c99a324788f0bf0a344d08de1f"
        ),
    ]
)

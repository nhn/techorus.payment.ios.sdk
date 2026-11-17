// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "PayChorusPayment",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "PayChorusPayment",
            targets: ["_PayChorusPayment"]
        ),
        .library(
            name: "PayChorusPaymentAppleAdapter",
            targets: ["_PayChorusPaymentAppleAdapter"]
        ),
        .library(
            name: "PayChorusPaymentCIapAppleAdapter",
            targets: ["_PayChorusPaymentCIapAppleProvider"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/nhn/gpc.appcommon.ios.sdk", .upToNextMinor(from: "0.6.0")),
        .package(url: "https://github.com/nhn/nhncloud.iap.ios.sdk.storekit1", exact: "1.11.1")
    ],
    targets: [
        // binaryTarget은 의존성을 가질 수 없어 wrapper target이 대신 선언한다.
        .target(
            name: "_PayChorusPayment",
            dependencies: [
                "PayChorusPayment",
                .product(name: "GPCAppCommon", package: "gpc.appcommon.ios.sdk")
            ],
            path: "Sources/_PayChorusPayment"
        ),
        .target(
            name: "_PayChorusPaymentAppleAdapter",
            dependencies: [
                "PayChorusPaymentAppleAdapter",
                "_PayChorusPayment"
            ],
            path: "Sources/_PayChorusPaymentAppleAdapter"
        ),
        .target(
            name: "_PayChorusPaymentCIapAppleProvider",
            dependencies: [
                "PayChorusPaymentCIapAppleProvider",
                "_PayChorusPaymentAppleAdapter",
                .product(name: "NHNCloudIAP", package: "nhncloud.iap.ios.sdk.storekit1")
            ],
            path: "Sources/_PayChorusPaymentCIapAppleProvider"
        ),
        .binaryTarget(
            name: "PayChorusPayment",
            url: "https://github.com/nhn/techorus.payment.ios.sdk/releases/download/0.7.2/PayChorusPayment-0.7.2.zip",
            checksum: "5f916b9466cb72bdbc09e178b6e5bfd00b2bf937ee6e0791cc3b78d73ac33260"
        ),
        .binaryTarget(
            name: "PayChorusPaymentAppleAdapter",
            url: "https://github.com/nhn/techorus.payment.ios.sdk/releases/download/0.7.2/PayChorusPaymentAppleAdapter-0.7.2.zip",
            checksum: "02c4879b14c946474a80fe3438fccd16dde27c67a3a74ccfa53c879878d7df35"
        ),
        .binaryTarget(
            name: "PayChorusPaymentCIapAppleProvider",
            url: "https://github.com/nhn/techorus.payment.ios.sdk/releases/download/0.7.2/PayChorusPaymentCIapAppleProvider-0.7.2.zip",
            checksum: "20b5c12b917bffb7d78b92c07635dc50705601740efe3278cd2aa243a86ee175"
        )
    ]
)

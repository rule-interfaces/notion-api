// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "notion-api",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Notion", targets: ["Notion"]),
        .library(name: "Notion HTTP Client", targets: ["Notion HTTP Client"]),
        .library(name: "Notion Test Support", targets: ["Notion Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Notion HTTP Client: the origin, the token and the version headers over http-client"),
        .trait(name: "Generator", description: "Notion Generator: writes Sources/Notion/Generated from the pinned description"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc-9562", branch: "main"),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Form", "Interface", "JSON"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["Macros", "IETF_RFC_9562"]),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["Macros", "IETF_RFC_9562"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Syntax"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "Notion Types",
            dependencies: [
                .product(name: "Coder", package: "coder"),
                .product(name: "IETF RFC 9562", package: "ietf-rfc-9562"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 9562", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Notion",
            dependencies: [
                .target(name: "Notion Types"),
                .product(name: "Interface", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "Coder", package: "coder"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Form IETF RFC 4122", package: "form"),
                .product(name: "IETF RFC 9562", package: "ietf-rfc-9562"),
                .product(name: "JSON IETF RFC 9562", package: "json"),
            ]
        ),
        .target(
            name: "Notion HTTP Client",
            dependencies: [
                .target(name: "Notion"),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "Notion Test Support",
            dependencies: [
                .target(name: "Notion"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "Interface", package: "interface"),
                .product(name: "Interface Test Support", package: "interface"),
            ]
        ),
        .executableTarget(
            name: "Notion Generator",
            dependencies: [
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"]))
            ]
        ),
        .testTarget(
            name: "Notion HTTP Client Tests",
            dependencies: [
                .target(name: "Notion"),
                .target(name: "Notion HTTP Client"),
                .target(name: "Notion Test Support"),
                .product(name: "Interface", package: "interface"),
                .product(name: "Interface Test Support", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ]
        ),
        .testTarget(
            name: "Notion Test Support Tests",
            dependencies: [
                .target(name: "Notion"),
                .target(name: "Notion Test Support"),
                .product(name: "Interface", package: "interface"),
                .product(name: "Interface Test Support", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ]
        ),
        .testTarget(
            name: "Notion Tests",
            dependencies: [
                .target(name: "Notion")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}

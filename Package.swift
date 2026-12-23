// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "PicoDocumentation",
    products: [
        .library(name: "PicoDocumentationSkills", targets: ["PicoDocumentationSkills"])
    ],
    targets: [
        .target(
            name: "PicoDocumentationSkills",
            // The manual stays in docs/ for the website, so the target starts at the package root.
            path: ".",
            exclude: [
                "AGENTS.md", "README.md", "Tests", "blog", "docusaurus.config.ts",
                "original content (to be rewritten)", "package-lock.json", "package.json",
                "sidebars.ts", "src", "static", "tsconfig.json"
            ],
            sources: ["Sources/PicoDocumentationSkills/PicoDocumentationSkills.swift"],
            resources: [.copy("Sources/PicoDocumentationSkills/Skills"), .copy("docs")]
        ),
        .testTarget(
            name: "PicoDocumentationSkillsTests",
            dependencies: ["PicoDocumentationSkills"]
        )
    ]
)

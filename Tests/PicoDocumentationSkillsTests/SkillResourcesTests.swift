import Foundation
import PicoDocumentationSkills
import Testing

@Test func bundledTopicsHaveIndependentEntryPoints() throws {
    let root = try #require(PicoDocumentationSkills.directoryURL)
    let entries = try FileManager.default.contentsOfDirectory(
        at: root,
        includingPropertiesForKeys: [.isDirectoryKey],
        options: [.skipsHiddenFiles]
    )

    #expect(entries.count > 1)

    for directory in entries {
        let properties = try directory.resourceValues(forKeys: [.isDirectoryKey])
        #expect(properties.isDirectory == true)

        let skillURL = directory.appendingPathComponent("SKILL.md")
        let markdown = try String(contentsOf: skillURL, encoding: .utf8)
        let sections = markdown.components(separatedBy: "\n---\n")
        let frontMatter = try #require(sections.first)
        #expect(frontMatter.hasPrefix("---\n"))
        #expect(frontMatter.split(separator: "\n").contains("name: \(directory.lastPathComponent)"))
        #expect(frontMatter.split(separator: "\n").contains { $0.hasPrefix("description: ") })
        #expect(sections.count > 1)
    }
}

@Test func bundledManualPagesHaveOneTitleAndABody() throws {
    let root = try #require(PicoDocumentationSkills.manualURL)
    let paths = try FileManager.default.subpathsOfDirectory(atPath: root.path).filter { $0.hasSuffix(".md") }

    #expect(paths.contains { $0.hasPrefix("user-guide/") })
    #expect(paths.contains { $0.hasPrefix("reference/") })

    for path in paths {
        let markdown = try String(contentsOf: root.appendingPathComponent(path), encoding: .utf8)
        #expect(markdown.hasPrefix("---\n"), "\(path)")
        let sections = markdown.components(separatedBy: "\n---\n")
        let titles = try #require(sections.first).split(separator: "\n").filter { $0.hasPrefix("title:") }
        #expect(titles.count == 1, "\(path)")
        let title = titles.first?.dropFirst("title:".count).trimmingCharacters(in: .whitespaces) ?? ""
        #expect(!title.isEmpty && !title.hasPrefix("|") && !title.hasPrefix(">"), "\(path)")
        let body = sections.dropFirst().joined().trimmingCharacters(in: .whitespacesAndNewlines)
        #expect(!body.isEmpty, "\(path)")
    }
}

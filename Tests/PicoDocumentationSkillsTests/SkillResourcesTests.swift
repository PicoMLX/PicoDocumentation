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

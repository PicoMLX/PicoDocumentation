import Foundation

public enum PicoDocumentationSkills {
    /// The bundled root whose immediate child folders contain the topic skills.
    public static var directoryURL: URL? {
        Bundle.module.url(forResource: "Skills", withExtension: nil)
    }

    /// The bundled copy of `docs/`, with the Markdown pages of the full manual.
    public static var manualURL: URL? {
        Bundle.module.url(forResource: "docs", withExtension: nil)
    }
}

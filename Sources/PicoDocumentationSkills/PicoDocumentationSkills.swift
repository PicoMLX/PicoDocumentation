import Foundation

public enum PicoDocumentationSkills {
    /// The bundled root whose immediate child folders contain the topic skills.
    public static var directoryURL: URL? {
        Bundle.module.url(forResource: "Skills", withExtension: nil)
    }
}

import Foundation

// MARK: - Theban Letter
// Theban is a substitution cipher for the Latin alphabet, so each entry maps
// one Latin letter to one Theban glyph (rendered via the bundled font).
struct ThebanLetter: Identifiable, Hashable {
    let id = UUID()
    let latin: String       // "A" ... "Z"
    let note: String        // Short factual note (English)
    let noteJa: String      // Short factual note (Japanese)
}

// MARK: - Charm (preset phrase witches commonly inscribe)
struct Charm: Identifiable, Hashable {
    let id = UUID()
    let text: String        // Latin phrase to encode, e.g. "BLESSED BE"
    let titleJa: String     // Japanese label
    let meaning: String     // English meaning / usage
    let meaningJa: String   // Japanese meaning / usage
}

// MARK: - Grimoire Entry (history & lore)
struct GrimoireEntry: Identifiable, Hashable {
    let id = UUID()
    let titleJa: String
    let title: String
    let bodyJa: String
    let body: String
}

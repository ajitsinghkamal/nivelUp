import Foundation
import SwiftData

private struct LegacyWord: Decodable {
    let spanish, english, pronunciation, example, translation: String
    let dueAt: Date
    let interval: Int
    let learned: Bool
}

enum StarterDeck {
    private static let seededKey = "palabra.starterDeck.seeded.v1"
    private static let correctedDeckKey = "palabra.correctedDeck.v1"
    private static let removedStarterWords = [
        "Abusto", "De leafed", "Deshechos", "Has to", "Hervir (ie)",
        "Me aburro", "Me cae bien!", "poderosa", "Poderoso",
        "Qué no te importen los demás!", "Reírse (ie)", "Rica",
        "Seguir + ing", "Sonreír (ie)", "Te hace buen en matemáticas",
        "Tritutar", "UFO", "Vaga", "Vago"
    ]

    static func seedIfNeeded(in context: ModelContext) {
        let needsLegacyMigration = !UserDefaults.standard.bool(forKey: seededKey)
        let needsCorrectedMigration = !UserDefaults.standard.bool(forKey: correctedDeckKey)
        let existing = (try? context.fetch(FetchDescriptor<VocabularyWord>())) ?? []
        var storedWords = Dictionary<String, VocabularyWord>()
        for word in existing { storedWords[normalized(word.spanish)] = word }
        var changed = false

        if needsLegacyMigration, existing.isEmpty,
           let data = UserDefaults.standard.data(forKey: "palabra.words.v1"),
           let legacy = try? JSONDecoder().decode([LegacyWord].self, from: data) {
            for word in legacy {
                let key = normalized(word.spanish)
                guard storedWords[key] == nil else { continue }
                let saved = VocabularyWord(spanish: word.spanish, english: word.english, dueAt: word.dueAt, interval: word.interval, learned: word.learned)
                context.insert(saved)
                storedWords[key] = saved
                changed = true
            }
        }

        if needsCorrectedMigration {
            let removed = Set(removedStarterWords.map(normalized))
            for key in removed {
                if let word = storedWords.removeValue(forKey: key) {
                    context.delete(word)
                    changed = true
                }
            }
        }

        // The corrected Markdown is authoritative for entries it contains.
        for word in markdownWords() {
            let key = normalized(word.spanish)
            if let saved = storedWords[key] {
                if saved.spanish != word.spanish { saved.spanish = word.spanish; changed = true }
                if saved.english != word.english { saved.english = word.english; changed = true }
            } else {
                context.insert(word)
                storedWords[key] = word
                changed = true
            }
        }

        guard changed || needsLegacyMigration || needsCorrectedMigration else { return }
        do {
            try context.save()
            UserDefaults.standard.set(true, forKey: seededKey)
            UserDefaults.standard.set(true, forKey: correctedDeckKey)
        } catch {
            print("Could not seed vocabulary database: \(error)")
        }
    }

    private static func normalized(_ spanish: String) -> String {
        spanish.folding(options: [.caseInsensitive, .diacriticInsensitive], locale: .current)
    }

    private static func markdownWords() -> [VocabularyWord] {
        guard let url = Bundle.main.url(forResource: "InitialWords", withExtension: "md"),
              let source = try? String(contentsOf: url, encoding: .utf8) else { return [] }

        var words: [VocabularyWord] = []
        var seen = Set<String>()
        for line in source.components(separatedBy: .newlines) where line.contains("|") {
            var cells = line.split(separator: "|", omittingEmptySubsequences: false)
                .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            if cells.first == "" { cells.removeFirst() }
            if cells.last == "" { cells.removeLast() }
            guard cells.count == 2 else { continue }
            let spanish = cells[0]
            let english = cells[1]
            let header = spanish.localizedCaseInsensitiveCompare("Spanish / phrase") == .orderedSame
                || spanish.localizedCaseInsensitiveCompare("Spanish") == .orderedSame
            let divider = cells.allSatisfy { !$0.isEmpty && $0.allSatisfy { $0 == "-" || $0 == ":" } }
            guard !header, !divider, !spanish.isEmpty, !english.isEmpty else { continue }
            let key = spanish.folding(options: [.caseInsensitive, .diacriticInsensitive], locale: .current)
            guard seen.insert(key).inserted else { continue }
            words.append(VocabularyWord(spanish: spanish, english: english))
        }
        return words
    }
}

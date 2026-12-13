import Foundation
import SwiftData

@Model
final class VocabularyWord {
    @Attribute(.unique) var spanish: String
    var english: String

    // Kept to preserve data created by the earlier review prototype.
    var dueAt: Date
    var interval: Int
    var learned: Bool

    init(spanish: String, english: String, dueAt: Date = .distantPast, interval: Int = 0, learned: Bool = false) {
        self.spanish = spanish
        self.english = english
        self.dueAt = dueAt
        self.interval = interval
        self.learned = learned
    }
}

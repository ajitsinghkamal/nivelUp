import SwiftUI
import SwiftData

@main
struct PalabraApp: App {
    private let container: ModelContainer

    init() {
        do {
            container = try ModelContainer(for: VocabularyWord.self)
        } catch {
            fatalError("Could not create the vocabulary database: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            HomeView()
                .tint(PalabraStyle.ink)
                .preferredColorScheme(.dark)
                .task { StarterDeck.seedIfNeeded(in: container.mainContext) }
        }
        .modelContainer(container)
    }
}

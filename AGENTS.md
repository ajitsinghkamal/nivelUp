# NivelUp project context

## Product

- NivelUp is a personal, offline iPhone app for practising Spanish vocabulary toward B1.
- The app shows only a Spanish word or phrase and its English meaning. Do not add pronunciation or example fields unless requested.
- Practice shuffles the entire deck, starts each card in a random language, and reshuffles after every full pass. There is no daily limit or scheduled session.
- Keep the dark color scheme in `Design/PalabraStyle.swift` consistent across new screens.

## Project and data

- Open `Palabra.xcodeproj` and use the `Palabra` scheme. The visible app name is **NivelUp**. Keep the existing bundle identifier when making routine changes so installed vocabulary stays with the app.
- The app targets iOS 17 or later and uses SwiftUI and SwiftData.
- `Models/VocabularyWord.swift` defines the persisted word. Its old review fields remain for compatibility; the current practice flow does not use them.
- `Resources/InitialWords.md` is the bundled two-column Spanish/English table. `Data/StarterDeck.swift` imports it on launch. New rows are added to SwiftData; matching Spanish entries get updated meanings. Empty meanings and duplicate Spanish entries are skipped. Removing a row does not normally delete a saved card.
- The importer also has one-time migration logic for data and obsolete words from the earlier prototype. Preserve existing user words when changing import behavior.
- Words added with the plus button are stored locally in SwiftData. Editing the bundled Markdown requires rebuilding and updating the app on the phone.

## Code layout

- `App/` contains the app entry point and database setup.
- `Models/` contains SwiftData models.
- `Data/` contains vocabulary import and migration logic.
- `Views/` contains the home screen, add-word form, and flashcards.
- `Design/` contains shared colors.
- `Resources/` contains the bundled vocabulary.
- Keep the README aligned with user-visible behavior and installation steps.

## Working in this repo

- Check the Xcode project file when adding, moving, or removing source or resource files so they remain in the target.
- Validate changes with Xcode when available. A syntax check alone does not confirm that SwiftData and SwiftUI macros compile.
- Do not add a `Co-authored-by` trailer to commits.

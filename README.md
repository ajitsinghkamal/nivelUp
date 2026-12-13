# NivelUp

Offline Spanish-English vocabulary flashcards for iPhone.

## Run in Xcode

Open `Palabra.xcodeproj` and run the **Palabra** scheme on an iPhone or simulator. The app appears as **NivelUp** on your iPhone. The app targets iOS 17 or later.

## Features

- The app uses a dark color scheme.
- Words live in a local SwiftData database.
- `Resources/InitialWords.md` is the corrected vocabulary source. It uses a two-column Markdown table with Spanish and English headers. After editing it, rebuild and update the app; the next launch adds new pairs and updates meanings for matching Spanish entries.
- Blank English cells and repeated Spanish entries are skipped. The corrected deck also removes obsolete entries from the previous starter file once.
- Add words with the plus button. Practice shuffles the whole deck, randomly starts each card with Spanish or English, and continues through every card; after the last card, it reshuffles.

## Source layout

- `App/` app entry point and database setup
- `Models/` SwiftData vocabulary model
- `Data/` starter deck Markdown importer
- `Views/` home, add word, and randomized flashcards
- `Design/` shared colors and style
- `Resources/` starter vocabulary

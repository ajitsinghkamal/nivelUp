# NivelUp

NivelUp is an offline iPhone app for practising Spanish vocabulary on the way to B1. It shows Spanish and English flashcards from a personal deck.

## Run on an iPhone

1. Open `Palabra.xcodeproj` in Xcode. The Xcode project and scheme are named **Palabra**; the app appears on the phone as **NivelUp**.
2. Select the **Palabra** target, open **Signing & Capabilities**, enable automatic signing, and choose your Apple development team. Change the bundle identifier if Xcode says `com.example.Palabra` is unavailable.
3. Connect an iPhone, select it as the run destination, and press **Run**. The app requires iOS 17 or later.

## Practice and save words

- **Shuffle and practice** runs through every saved word in a random order. Each card randomly starts in Spanish or English. Tap to flip it, then choose **Next word**. After the last card, the deck reshuffles and continues.
- Tap **+** on the home screen to save a Spanish word and its English meaning. The app stores words locally with SwiftData.
- There is no account, cloud sync, or daily card limit. Deleting the app also deletes words saved only on that device.

## Edit the bundled vocabulary

The starter list is [Resources/InitialWords.md](Resources/InitialWords.md), a two-column Markdown table:

```markdown
| Spanish / phrase | English / meaning |
|---|---|
| darse cuenta de | to realize |
```

Add rows to that file, then rebuild and update the app on your iPhone. On launch, NivelUp adds new pairs to its database and updates the English meaning of matching Spanish entries. It skips rows with an empty cell and repeated Spanish entries. Words saved in the app remain in the database even if they are absent from the Markdown file. Removing a row from the Markdown file does not delete an existing card.

When upgrading from the original starter deck to the corrected deck, a one-time migration removes terms that were dropped from the original file.

The Markdown file is bundled into the app at build time, so editing it on the Mac does not change an already installed copy until you build and install an update.

## Project layout

| Directory | Purpose |
|---|---|
| `App/` | App entry point and database setup |
| `Models/` | SwiftData vocabulary model |
| `Data/` | Markdown import and existing-data migration |
| `Views/` | Home, add-word form, and flashcards |
| `Design/` | Shared dark color palette |
| `Resources/` | Bundled vocabulary table |

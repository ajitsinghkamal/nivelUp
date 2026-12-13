import SwiftUI
import SwiftData

struct AddWordView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @Query private var words: [VocabularyWord]
    @State private var spanish = ""
    @State private var english = ""
    @State private var duplicate = false

    private var canSave: Bool {
        !spanish.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !english.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Word") {
                    TextField("Spanish", text: $spanish).textInputAutocapitalization(.never)
                    TextField("English", text: $english)
                }
                Section { Text("Saved on this device in your vocabulary database.").font(.footnote).foregroundStyle(PalabraStyle.muted) }
            }
            .navigationTitle("Add a word").navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) { Button("Save", action: saveWord).disabled(!canSave) }
            }
            .alert("Word already saved", isPresented: $duplicate) { Button("OK", role: .cancel) { } }
                message: { Text("There’s already a card for this Spanish word.") }
        }
    }

    private func saveWord() {
        let spanish = spanish.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !words.contains(where: { $0.spanish.localizedCaseInsensitiveCompare(spanish) == .orderedSame }) else {
            duplicate = true
            return
        }
        context.insert(VocabularyWord(spanish: spanish, english: english.trimmingCharacters(in: .whitespacesAndNewlines)))
        do { try context.save(); dismiss() }
        catch { print("Could not save vocabulary word: \(error)") }
    }
}

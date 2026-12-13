import SwiftUI
import SwiftData

struct RandomFlashcardsView: View {
    @Environment(\.dismiss) private var dismiss
    @Query(sort: \VocabularyWord.spanish) private var words: [VocabularyWord]
    @State private var shuffledWords: [VocabularyWord] = []
    @State private var index = 0
    @State private var showingEnglish = false

    private var currentWord: VocabularyWord? {
        shuffledWords.indices.contains(index) ? shuffledWords[index] : nil
    }

    var body: some View {
        ZStack {
            PalabraStyle.paper.ignoresSafeArea()
            VStack(spacing: 0) {
                HStack {
                    Button { dismiss() } label: {
                        Image(systemName: "xmark").font(.system(size: 14, weight: .semibold)).foregroundStyle(PalabraStyle.ink)
                            .frame(width: 42, height: 42).background(PalabraStyle.surface, in: Circle())
                    }
                    Spacer()
                    Text("SHUFFLED DECK").font(.system(size: 11, weight: .bold, design: .rounded)).tracking(1.5).foregroundStyle(PalabraStyle.muted)
                    Spacer()
                    Text(shuffledWords.isEmpty ? "0" : "\(index + 1)/\(shuffledWords.count)")
                        .font(.system(size: 13, weight: .semibold, design: .rounded)).foregroundStyle(PalabraStyle.ink).frame(minWidth: 42, minHeight: 42)
                }.padding(.horizontal, 22).padding(.top, 14)

                if let word = currentWord {
                    ProgressView(value: Double(index + 1), total: Double(shuffledWords.count))
                        .tint(PalabraStyle.lime).padding(.horizontal, 22).padding(.top, 22)
                    Spacer(minLength: 24)
                    flashcard(word)
                        .padding(.horizontal, 22)
                        .onTapGesture { withAnimation(.spring(response: 0.35)) { showingEnglish.toggle() } }
                    Spacer(minLength: 24)
                    Button(index == shuffledWords.count - 1 ? "Shuffle again" : "Next word") { advance() }
                        .font(.system(size: 16, weight: .semibold, design: .rounded)).foregroundStyle(PalabraStyle.onAction)
                        .frame(maxWidth: .infinity).padding(17).background(PalabraStyle.action, in: RoundedRectangle(cornerRadius: 17))
                        .padding(.horizontal, 22).padding(.bottom, 28)
                } else {
                    Spacer()
                    VStack(spacing: 16) {
                        Image(systemName: "square.stack.3d.up").font(.system(size: 40)).foregroundStyle(PalabraStyle.ink)
                        Text("Your deck is empty").font(.system(size: 30, weight: .semibold, design: .serif)).foregroundStyle(PalabraStyle.ink)
                        Text("Add a Spanish-English word to get started.").font(.system(size: 15)).foregroundStyle(PalabraStyle.muted).multilineTextAlignment(.center)
                    }.padding(28).background(PalabraStyle.surface, in: RoundedRectangle(cornerRadius: 26)).padding(.horizontal, 24)
                    Spacer()
                }
            }
        }
        .onAppear { startShuffledDeck() }
    }

    private func flashcard(_ word: VocabularyWord) -> some View {
        VStack(spacing: 0) {
            HStack {
                Text(showingEnglish ? "ENGLISH" : "SPANISH")
                    .font(.system(size: 10, weight: .bold, design: .rounded)).tracking(1.5).foregroundStyle(PalabraStyle.muted)
                Spacer()
                Image(systemName: "arrow.2.squarepath").font(.system(size: 16)).foregroundStyle(PalabraStyle.ink.opacity(0.55))
            }
            Spacer()
            Text(showingEnglish ? word.english : word.spanish)
                .font(.system(size: showingEnglish ? 29 : 38, weight: .semibold, design: .serif))
                .foregroundStyle(PalabraStyle.ink).multilineTextAlignment(.center)
            Spacer()
            Text("TAP TO FLIP").font(.system(size: 10, weight: .bold, design: .rounded)).tracking(1).foregroundStyle(PalabraStyle.muted.opacity(0.7))
        }
        .padding(25).frame(maxWidth: .infinity).frame(height: 410).background(PalabraStyle.card, in: RoundedRectangle(cornerRadius: 28))
        .overlay(RoundedRectangle(cornerRadius: 28).stroke(PalabraStyle.ink.opacity(0.08), lineWidth: 1))
        .shadow(color: .black.opacity(0.35), radius: 22, x: 0, y: 12).contentShape(RoundedRectangle(cornerRadius: 28))
    }

    private func startShuffledDeck() {
        shuffledWords = words.shuffled()
        index = 0
        showingEnglish = Bool.random()
    }

    private func advance() {
        showingEnglish = Bool.random()
        if index + 1 < shuffledWords.count {
            index += 1
            return
        }
        let previous = shuffledWords.last?.spanish
        shuffledWords = words.shuffled()
        if shuffledWords.count > 1, shuffledWords.first?.spanish == previous,
           let different = shuffledWords.indices.dropFirst().first(where: { shuffledWords[$0].spanish != previous }) {
            shuffledWords.swapAt(0, different)
        }
        index = 0
    }
}

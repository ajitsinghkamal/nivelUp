import SwiftUI
import SwiftData

struct HomeView: View {
    @Query(sort: \VocabularyWord.spanish) private var words: [VocabularyWord]
    @State private var practicing = false
    @State private var addingWord = false

    var body: some View {
        ZStack {
            PalabraStyle.paper.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 28) {
                    HStack {
                        Text("NivelUp").font(.system(size: 27, weight: .bold, design: .rounded)).foregroundStyle(PalabraStyle.ink)
                        Spacer()
                        Button { addingWord = true } label: {
                            Image(systemName: "plus").font(.system(size: 17, weight: .semibold)).foregroundStyle(PalabraStyle.ink)
                                .frame(width: 42, height: 42).background(PalabraStyle.surface, in: Circle())
                        }.accessibilityLabel("Add a vocabulary word")
                    }
                    VStack(alignment: .leading, spacing: 10) {
                        Text("SPANISH TO B1").font(.system(size: 11, weight: .bold, design: .rounded)).tracking(1.6).foregroundStyle(PalabraStyle.muted)
                        Text("A little closer\nto B1.")
                            .font(.system(size: 36, weight: .semibold, design: .serif)).lineSpacing(1).foregroundStyle(PalabraStyle.ink)
                    }
                    HStack(spacing: 12) {
                        StatTile(value: "\(words.count)", label: "WORDS IN YOUR DECK", icon: "square.stack.3d.up")
                        StatTile(value: "↻", label: "NEW RANDOM ORDER", icon: "shuffle")
                    }
                    Button { practicing = true } label: {
                        HStack(spacing: 16) {
                            VStack(alignment: .leading, spacing: 7) {
                                Text(words.isEmpty ? "Add your first word" : "Shuffle and practice")
                                    .font(.system(size: 19, weight: .semibold, design: .rounded))
                                Text(words.isEmpty ? "Build a Spanish-English deck." : "Every saved word, in a random order.")
                                    .font(.system(size: 14)).foregroundStyle(PalabraStyle.onAction.opacity(0.76))
                            }
                            Spacer(minLength: 0)
                            Image(systemName: "shuffle").font(.system(size: 16, weight: .semibold))
                                .foregroundStyle(PalabraStyle.paper).frame(width: 42, height: 42).background(PalabraStyle.lime, in: Circle())
                        }
                        .foregroundStyle(PalabraStyle.onAction).padding(20).background(PalabraStyle.action, in: RoundedRectangle(cornerRadius: 24))
                    }
                    .buttonStyle(.plain)
                    .disabled(words.isEmpty)
                    HStack(alignment: .top, spacing: 12) {
                        Image(systemName: "lightbulb.fill").foregroundStyle(PalabraStyle.ink)
                        Text("Cards appear in a shuffled order. Tap a card to flip between Spanish and English, then move to the next word.")
                            .font(.system(size: 14)).foregroundStyle(PalabraStyle.muted).fixedSize(horizontal: false, vertical: true)
                    }.padding(16).background(PalabraStyle.surface, in: RoundedRectangle(cornerRadius: 18))
                }.padding(.horizontal, 22).padding(.top, 18).padding(.bottom, 32)
            }
        }
        .fullScreenCover(isPresented: $practicing) { RandomFlashcardsView() }
        .sheet(isPresented: $addingWord) { AddWordView() }
    }
}

private struct StatTile: View {
    let value: String
    let label: String
    let icon: String

    var body: some View {
        VStack(alignment: .leading, spacing: 13) {
            Image(systemName: icon).font(.system(size: 16, weight: .medium)).foregroundStyle(PalabraStyle.ink)
            Text(value).font(.system(size: 29, weight: .semibold, design: .rounded)).foregroundStyle(PalabraStyle.ink)
            Text(label).font(.system(size: 9, weight: .bold, design: .rounded)).tracking(1.1).foregroundStyle(PalabraStyle.muted)
        }
        .frame(maxWidth: .infinity, alignment: .leading).padding(17)
        .background(PalabraStyle.surface, in: RoundedRectangle(cornerRadius: 20))
    }
}

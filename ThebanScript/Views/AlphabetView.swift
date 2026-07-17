import SwiftUI

struct AlphabetView: View {
    @State private var selected: ThebanLetter?

    private let columns = [GridItem(.adaptive(minimum: 74), spacing: 14)]

    var body: some View {
        NavigationStack {
            ZStack {
                NightBackground()

                ScrollView {
                    VStack(spacing: 20) {
                        VStack(spacing: 6) {
                            Text("文字表")
                                .font(.system(size: 20, weight: .light, design: .serif))
                                .foregroundColor(Grimoire.moonSilver)
                            Text("The Theban Alphabet")
                                .font(.system(size: 11, weight: .light, design: .serif))
                                .italic()
                                .foregroundColor(Grimoire.sage.opacity(0.6))
                            RunicDivider().frame(width: 200)
                        }
                        .padding(.top, 16)

                        LazyVGrid(columns: columns, spacing: 14) {
                            ForEach(ThebanData.alphabet) { letter in
                                Button {
                                    selected = letter
                                } label: {
                                    VStack(spacing: 6) {
                                        Text(letter.latin)
                                            .font(ThebanFont.of(size: 38))
                                            .foregroundColor(Grimoire.glyphGlow)
                                        Text(letter.latin)
                                            .font(.system(size: 13, weight: .regular))
                                            .foregroundColor(Grimoire.sage.opacity(0.8))
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 14)
                                    .background(
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(Grimoire.deepMoss.opacity(0.5))
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 12)
                                                    .stroke(Grimoire.candle.opacity(0.18), lineWidth: 1)
                                            )
                                    )
                                }
                            }
                        }

                        Text("※ テーバン文字は独自の言語ではなく、ラテン文字の換字暗号です。")
                            .font(.system(size: 10, weight: .light, design: .serif))
                            .foregroundColor(Grimoire.faint.opacity(0.6))
                            .multilineTextAlignment(.center)
                            .padding(.top, 4)

                        Spacer(minLength: 30)
                    }
                    .padding()
                }
            }
            .navigationTitle("文字")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(item: $selected) { letter in
                LetterDetailSheet(letter: letter)
                    .presentationDetents([.height(360)])
                    .presentationBackground(Grimoire.ink)
            }
        }
    }
}

struct LetterDetailSheet: View {
    let letter: ThebanLetter

    var body: some View {
        ZStack {
            NightBackground()
            VStack(spacing: 20) {
                Text(letter.latin)
                    .font(ThebanFont.of(size: 110))
                    .foregroundColor(Grimoire.glyphGlow)
                    .candleGlow()
                    .padding(.top, 30)

                Text(letter.latin)
                    .font(.system(size: 34, weight: .light))
                    .foregroundColor(Grimoire.moonSilver)

                RunicDivider().frame(width: 160)

                if !letter.noteJa.isEmpty {
                    VStack(spacing: 6) {
                        Text(letter.noteJa)
                            .font(.system(size: 13, weight: .regular, design: .serif))
                            .foregroundColor(Grimoire.parchment.opacity(0.9))
                        Text(letter.note)
                            .font(.system(size: 11, weight: .light, design: .serif))
                            .italic()
                            .foregroundColor(Grimoire.faint.opacity(0.7))
                    }
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 30)
                }
                Spacer()
            }
        }
    }
}

#Preview { AlphabetView() }

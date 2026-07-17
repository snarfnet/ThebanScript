import SwiftUI

struct HomeView: View {
    // A deterministic "letter of the day" from the alphabet.
    private var todayLetter: ThebanLetter {
        let day = Calendar.current.ordinality(of: .day, in: .era, for: Date()) ?? 0
        return ThebanData.alphabet[day % ThebanData.alphabet.count]
    }

    var body: some View {
        NavigationStack {
            ZStack {
                NightBackground()

                ScrollView {
                    VStack(spacing: 24) {
                        // Title
                        VStack(spacing: 8) {
                            Text("ABCDEFG")
                                .font(ThebanFont.of(size: 40))
                                .foregroundColor(Grimoire.glyphGlow)
                                .candleGlow()
                                .padding(.bottom, 4)

                            Text("テーバン文字")
                                .font(.system(size: 24, weight: .light, design: .serif))
                                .foregroundColor(Grimoire.moonSilver)

                            Text("The Witches' Alphabet")
                                .font(.system(size: 12, weight: .light, design: .serif))
                                .italic()
                                .foregroundColor(Grimoire.sage.opacity(0.6))

                            RunicDivider().frame(width: 220)
                        }
                        .padding(.top, 20)

                        // Letter of the day
                        VStack(spacing: 14) {
                            SectionHeader(ja: "今日の一文字", en: "Letter of the Day")

                            HStack(spacing: 20) {
                                Text(todayLetter.latin)
                                    .font(ThebanFont.of(size: 64))
                                    .foregroundColor(Grimoire.glyphGlow)
                                    .candleGlow()
                                    .frame(width: 90)

                                VStack(alignment: .leading, spacing: 6) {
                                    Text(todayLetter.latin)
                                        .font(.system(size: 30, weight: .light))
                                        .foregroundColor(Grimoire.moonSilver)
                                    if !todayLetter.noteJa.isEmpty {
                                        Text(todayLetter.noteJa)
                                            .font(.system(size: 12, weight: .regular, design: .serif))
                                            .foregroundColor(Grimoire.sage.opacity(0.8))
                                    }
                                }
                                Spacer()
                            }
                        }
                        .parchmentCard()

                        // Intro
                        VStack(alignment: .leading, spacing: 12) {
                            SectionHeader(ja: "この書について", en: "About")

                            Text("テーバン文字は「魔女のアルファベット」とも呼ばれ、ラテン文字を一対一で置き換える換字文字です。16世紀のアグリッパの著作で広まり、今日では影の書に呪文を秘めて記すために使われます。")
                                .font(.system(size: 13, weight: .regular, design: .serif))
                                .foregroundColor(Grimoire.parchment.opacity(0.9))
                                .lineSpacing(5)

                            Text("The Theban script, or Witches' Alphabet, is a one-to-one cipher for the Latin letters. Enter text in the Write tab to see it transform.")
                                .font(.system(size: 11, weight: .light, design: .serif))
                                .italic()
                                .foregroundColor(Grimoire.faint.opacity(0.7))
                                .lineSpacing(4)
                        }
                        .parchmentCard()

                        Spacer(minLength: 30)
                    }
                    .padding()
                }
            }
            .navigationTitle("書")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview { HomeView() }

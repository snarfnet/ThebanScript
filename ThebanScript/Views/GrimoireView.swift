import SwiftUI

struct GrimoireView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                NightBackground()

                ScrollView {
                    VStack(spacing: 16) {
                        VStack(spacing: 6) {
                            Text("典")
                                .font(.system(size: 20, weight: .light, design: .serif))
                                .foregroundColor(Grimoire.moonSilver)
                            Text("The Grimoire")
                                .font(.system(size: 11, weight: .light, design: .serif))
                                .italic()
                                .foregroundColor(Grimoire.sage.opacity(0.6))
                            RunicDivider().frame(width: 200)
                        }
                        .padding(.top, 16)

                        ForEach(ThebanData.grimoire) { entry in
                            entryCard(entry)
                        }

                        Text("テーバン文字はパブリックドメインの歴史的資料に基づきます。")
                            .font(.system(size: 10, weight: .light, design: .serif))
                            .foregroundColor(Grimoire.faint.opacity(0.6))
                            .multilineTextAlignment(.center)
                            .padding(.top, 4)

                        Spacer(minLength: 30)
                    }
                    .padding()
                }
            }
            .navigationTitle("典")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func entryCard(_ entry: GrimoireEntry) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            VStack(alignment: .leading, spacing: 2) {
                Text(entry.titleJa)
                    .font(.system(size: 16, weight: .medium, design: .serif))
                    .foregroundColor(Grimoire.candle.opacity(0.9))
                Text(entry.title)
                    .font(.system(size: 11, weight: .light, design: .serif))
                    .italic()
                    .foregroundColor(Grimoire.faint.opacity(0.7))
            }

            Text(entry.bodyJa)
                .font(.system(size: 13, weight: .regular, design: .serif))
                .foregroundColor(Grimoire.parchment.opacity(0.9))
                .lineSpacing(5)

            Text(entry.body)
                .font(.system(size: 11, weight: .light, design: .serif))
                .italic()
                .foregroundColor(Grimoire.faint.opacity(0.7))
                .lineSpacing(4)
        }
        .parchmentCard()
    }
}

#Preview { GrimoireView() }

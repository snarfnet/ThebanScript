import SwiftUI

struct CharmsView: View {
    @State private var copied: UUID?

    var body: some View {
        NavigationStack {
            ZStack {
                NightBackground()

                ScrollView {
                    VStack(spacing: 16) {
                        VStack(spacing: 6) {
                            Text("護符の言葉")
                                .font(.system(size: 20, weight: .light, design: .serif))
                                .foregroundColor(Grimoire.moonSilver)
                            Text("Charms")
                                .font(.system(size: 11, weight: .light, design: .serif))
                                .italic()
                                .foregroundColor(Grimoire.sage.opacity(0.6))
                            RunicDivider().frame(width: 200)
                        }
                        .padding(.top, 16)

                        ForEach(ThebanData.charms) { charm in
                            charmCard(charm)
                        }

                        Spacer(minLength: 30)
                    }
                    .padding()
                }
            }
            .navigationTitle("護符")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func charmCard(_ charm: Charm) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(ThebanData.toTheban(charm.text))
                .font(ThebanFont.of(size: 34))
                .foregroundColor(Grimoire.glyphGlow)
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.vertical, 6)

            HStack(alignment: .firstTextBaseline) {
                VStack(alignment: .leading, spacing: 3) {
                    Text(charm.titleJa)
                        .font(.system(size: 15, weight: .medium, design: .serif))
                        .foregroundColor(Grimoire.moonSilver)
                    Text(charm.text)
                        .font(.system(size: 12, weight: .light))
                        .foregroundColor(Grimoire.sage.opacity(0.8))
                }
                Spacer()
                Button {
                    UIPasteboard.general.string = ThebanData.toTheban(charm.text)
                    copied = charm.id
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                        if copied == charm.id { copied = nil }
                    }
                } label: {
                    Image(systemName: copied == charm.id ? "checkmark.circle.fill" : "doc.on.doc")
                        .font(.system(size: 18))
                        .foregroundColor(copied == charm.id ? Grimoire.moss : Grimoire.candle)
                }
            }

            Text(charm.meaningJa)
                .font(.system(size: 12, weight: .regular, design: .serif))
                .foregroundColor(Grimoire.parchment.opacity(0.85))
            Text(charm.meaning)
                .font(.system(size: 10, weight: .light, design: .serif))
                .italic()
                .foregroundColor(Grimoire.faint.opacity(0.7))
        }
        .parchmentCard()
    }
}

#Preview { CharmsView() }

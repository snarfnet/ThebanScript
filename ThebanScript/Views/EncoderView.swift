import SwiftUI

struct EncoderView: View {
    @State private var inputText: String = CommandLine.arguments.contains(where: { $0.hasPrefix("SCREENSHOT_MODE") }) ? "blessed be" : ""
    @State private var glyphSize: CGFloat = 44
    @State private var shareImage: ShareableImage?

    private var thebanText: String { ThebanData.toTheban(inputText) }

    var body: some View {
        NavigationStack {
            ZStack {
                NightBackground()

                ScrollView {
                    VStack(spacing: 24) {
                        VStack(spacing: 6) {
                            Text("記す")
                                .font(.system(size: 20, weight: .light, design: .serif))
                                .foregroundColor(Grimoire.moonSilver)
                            Text("Write in Theban")
                                .font(.system(size: 11, weight: .light, design: .serif))
                                .italic()
                                .foregroundColor(Grimoire.sage.opacity(0.6))
                            RunicDivider().frame(width: 200)
                        }
                        .padding(.top, 16)

                        // Input
                        VStack(alignment: .leading, spacing: 8) {
                            SectionHeader(ja: "英語・ローマ字を入力", en: "Enter Latin text")
                            TextField("e.g. blessed be", text: $inputText, axis: .vertical)
                                .foregroundColor(Grimoire.moonSilver)
                                .font(.system(size: 18, weight: .light))
                                .autocorrectionDisabled()
                                .textInputAutocapitalization(.never)
                                .lineLimit(1...4)
                                .padding(14)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Grimoire.deepMoss.opacity(0.5))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12)
                                                .stroke(Grimoire.candle.opacity(0.2), lineWidth: 1)
                                        )
                                )
                        }

                        // Theban rendering
                        VStack(alignment: .leading, spacing: 12) {
                            SectionHeader(ja: "テーバン文字", en: "In Theban")

                            thebanRender
                                .frame(maxWidth: .infinity, minHeight: 120)
                                .padding(.vertical, 8)

                            // Size slider
                            HStack(spacing: 10) {
                                Image(systemName: "textformat.size.smaller")
                                    .foregroundColor(Grimoire.faint)
                                Slider(value: $glyphSize, in: 28...72)
                                    .tint(Grimoire.candle)
                                Image(systemName: "textformat.size.larger")
                                    .foregroundColor(Grimoire.faint)
                            }
                        }
                        .parchmentCard()

                        // Actions
                        if !inputText.isEmpty {
                            HStack(spacing: 12) {
                                actionButton(icon: "doc.on.doc", label: "コピー") {
                                    UIPasteboard.general.string = thebanText
                                }
                                actionButton(icon: "square.and.arrow.up", label: "画像で共有") {
                                    renderAndShare()
                                }
                            }
                        }

                        Text("※ 文末には終止符を添えるのが習わしです。")
                            .font(.system(size: 10, weight: .light, design: .serif))
                            .foregroundColor(Grimoire.faint.opacity(0.6))

                        Spacer(minLength: 30)
                    }
                    .padding()
                }
            }
            .navigationTitle("記す")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(item: $shareImage) { item in
                ActivityView(items: [item.image])
            }
        }
    }

    @ViewBuilder
    private var thebanRender: some View {
        if inputText.isEmpty {
            Text("ここに変換結果が表示されます")
                .font(.system(size: 13, weight: .light, design: .serif))
                .foregroundColor(Grimoire.faint.opacity(0.5))
                .frame(maxWidth: .infinity)
        } else {
            Text(thebanText)
                .font(ThebanFont.of(size: glyphSize))
                .foregroundColor(Grimoire.glyphGlow)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
                .candleGlow()
        }
    }

    private func actionButton(icon: String, label: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                Text(label)
                    .font(.system(size: 14, weight: .regular, design: .serif))
            }
            .foregroundColor(Grimoire.candle)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Grimoire.deepMoss.opacity(0.6))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Grimoire.candle.opacity(0.3), lineWidth: 1)
                    )
            )
        }
    }

    @MainActor
    private func renderAndShare() {
        let card = ThebanShareCard(latin: inputText, theban: thebanText)
        let renderer = ImageRenderer(content: card)
        renderer.scale = 3.0
        if let ui = renderer.uiImage {
            shareImage = ShareableImage(image: ui)
        }
    }
}

// MARK: - Share Card
struct ThebanShareCard: View {
    let latin: String
    let theban: String

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Grimoire.ink, Grimoire.nightForest],
                startPoint: .top, endPoint: .bottom
            )
            VStack(spacing: 22) {
                Text(theban)
                    .font(ThebanFont.of(size: 60))
                    .foregroundColor(Grimoire.glyphGlow)
                    .multilineTextAlignment(.center)

                Rectangle()
                    .fill(Grimoire.candle.opacity(0.4))
                    .frame(width: 160, height: 1)

                Text(latin.uppercased())
                    .font(.system(size: 18, weight: .light, design: .serif))
                    .foregroundColor(Grimoire.sage)
                    .multilineTextAlignment(.center)

                Text("Theban Script · 魔女の文字")
                    .font(.system(size: 11, weight: .light, design: .serif))
                    .italic()
                    .foregroundColor(Grimoire.faint.opacity(0.7))
            }
            .padding(50)
        }
        .frame(width: 600, height: 600)
    }
}

// MARK: - Share plumbing
struct ShareableImage: Identifiable {
    let id = UUID()
    let image: UIImage
}

struct ActivityView: UIViewControllerRepresentable {
    let items: [Any]
    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }
    func updateUIViewController(_ vc: UIActivityViewController, context: Context) {}
}

#Preview { EncoderView() }

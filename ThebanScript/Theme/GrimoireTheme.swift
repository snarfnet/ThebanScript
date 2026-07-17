import SwiftUI

// MARK: - Grimoire Color Palette (candlelit witch's night)
enum Grimoire {
    static let ink = Color(red: 0.04, green: 0.05, blue: 0.05)
    static let nightForest = Color(red: 0.06, green: 0.09, blue: 0.08)
    static let deepMoss = Color(red: 0.09, green: 0.14, blue: 0.11)
    static let moss = Color(red: 0.35, green: 0.45, blue: 0.32)
    static let sage = Color(red: 0.62, green: 0.68, blue: 0.55)
    static let moonSilver = Color(red: 0.86, green: 0.88, blue: 0.82)
    static let parchment = Color(red: 0.80, green: 0.74, blue: 0.58)
    static let candle = Color(red: 0.92, green: 0.72, blue: 0.36)
    static let candleGlow = Color(red: 0.98, green: 0.82, blue: 0.48)
    static let bloodMoon = Color(red: 0.62, green: 0.20, blue: 0.20)
    static let violet = Color(red: 0.40, green: 0.28, blue: 0.52)
    static let faint = Color(red: 0.55, green: 0.58, blue: 0.50)
    static let glyphGlow = Color(red: 0.95, green: 0.78, blue: 0.44)
}

// MARK: - Theban Font Helper
enum ThebanFont {
    /// Renders text in the bundled Theban script font.
    static func of(size: CGFloat) -> Font {
        .custom("Theban", size: size)
    }
}

// MARK: - Night Forest Background
struct NightBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Grimoire.ink, Grimoire.nightForest, Grimoire.ink],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            // Drifting embers / faint stars
            Canvas { context, size in
                let count = 90
                for i in 0..<count {
                    let seed = i * 6151 + 971
                    let x = CGFloat(seed % Int(size.width))
                    let y = CGFloat((seed * 5) % Int(size.height))
                    let b = Double((seed * 11) % 100) / 100.0
                    let s = CGFloat(1 + (seed % 3))
                    let warm = (seed % 4 == 0)
                    context.fill(
                        Path(ellipseIn: CGRect(x: x, y: y, width: s, height: s)),
                        with: .color((warm ? Grimoire.candle : Grimoire.sage).opacity(0.08 + b * 0.35))
                    )
                }
            }
            .ignoresSafeArea()

            // Candle glow from below
            RadialGradient(
                colors: [Grimoire.candle.opacity(0.14), .clear],
                center: .init(x: 0.5, y: 1.05),
                startRadius: 30,
                endRadius: 380
            )
            .ignoresSafeArea()

            // Moss haze
            RadialGradient(
                colors: [Grimoire.deepMoss.opacity(0.5), .clear],
                center: .init(x: 0.2, y: 0.15),
                startRadius: 40,
                endRadius: 300
            )
            .ignoresSafeArea()
        }
    }
}

// MARK: - Parchment Card
struct ParchmentCard: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(.ultraThinMaterial.opacity(0.25))
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Grimoire.deepMoss.opacity(0.55))
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(
                        LinearGradient(
                            colors: [
                                Grimoire.candle.opacity(0.28),
                                Grimoire.moss.opacity(0.12),
                                Grimoire.parchment.opacity(0.20)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1
                    )
            )
    }
}

// MARK: - Candle Glow
struct CandleGlow: ViewModifier {
    var color: Color = Grimoire.candle
    @State private var pulse = false

    func body(content: Content) -> some View {
        content
            .shadow(color: color.opacity(pulse ? 0.45 : 0.18), radius: pulse ? 14 : 7)
            .onAppear {
                withAnimation(.easeInOut(duration: 2.8).repeatForever(autoreverses: true)) {
                    pulse = true
                }
            }
    }
}

// MARK: - Pentacle Divider
struct RunicDivider: View {
    var body: some View {
        HStack(spacing: 12) {
            line
            Image(systemName: "moon.stars.fill")
                .font(.system(size: 10))
                .foregroundColor(Grimoire.candle.opacity(0.6))
            line
        }
        .padding(.vertical, 8)
    }

    private var line: some View {
        Rectangle()
            .fill(
                LinearGradient(
                    colors: [.clear, Grimoire.candle.opacity(0.35), .clear],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .frame(height: 1)
    }
}

// MARK: - Section Header (bilingual)
struct SectionHeader: View {
    let ja: String
    let en: String
    var body: some View {
        HStack(spacing: 6) {
            Text(ja)
                .font(.system(size: 14, weight: .medium, design: .serif))
                .foregroundColor(Grimoire.candle.opacity(0.85))
            Text("· \(en)")
                .font(.system(size: 10, weight: .light, design: .serif))
                .italic()
                .foregroundColor(Grimoire.candle.opacity(0.4))
            Spacer()
        }
    }
}

extension View {
    func parchmentCard() -> some View { modifier(ParchmentCard()) }
    func candleGlow(_ color: Color = Grimoire.candle) -> some View { modifier(CandleGlow(color: color)) }
}

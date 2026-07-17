import SwiftUI

struct ContentView: View {
    @State private var showPortal: Bool
    @State private var portalOpacity = 1.0
    @State private var portalScale = 1.0
    @State private var selectedTab: Int

    init(screenshotIndex: Int = 0) {
        // Screenshot mode: skip the portal and open a chosen tab for App Store shots.
        let tab: Int
        switch screenshotIndex {
        case 1: tab = 2   // Encoder
        case 2: tab = 1   // Alphabet
        case 3: tab = 3   // Charms
        default: tab = 0  // Home
        }
        _selectedTab = State(initialValue: tab)
        _showPortal = State(initialValue: screenshotIndex == 0)
    }

    var body: some View {
        ZStack {
            TabView(selection: $selectedTab) {
                HomeView()
                    .tabItem { Label("書", systemImage: "book.closed.fill") }
                    .tag(0)

                AlphabetView()
                    .tabItem { Label("文字", systemImage: "character.book.closed.fill") }
                    .tag(1)

                EncoderView()
                    .tabItem { Label("記す", systemImage: "pencil.and.scribble") }
                    .tag(2)

                CharmsView()
                    .tabItem { Label("護符", systemImage: "seal.fill") }
                    .tag(3)

                GrimoireView()
                    .tabItem { Label("典", systemImage: "text.book.closed.fill") }
                    .tag(4)
            }
            .tint(Grimoire.candle)

            if showPortal {
                PortalView {
                    withAnimation(.easeInOut(duration: 1.4)) {
                        portalOpacity = 0
                        portalScale = 1.12
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) {
                        showPortal = false
                    }
                }
                .opacity(portalOpacity)
                .scaleEffect(portalScale)
            }
        }
    }
}

// MARK: - Portal (Launch Screen)
struct PortalView: View {
    let onOpen: () -> Void
    @State private var ringRotation = 0.0
    @State private var glowPulse = false
    @State private var titleReveal = false

    var body: some View {
        ZStack {
            NightBackground()

            // Candle-lit sigil rings
            ZStack {
                ForEach(0..<3) { i in
                    Circle()
                        .stroke(
                            Grimoire.candle.opacity(0.16 + Double(i) * 0.08),
                            lineWidth: 1
                        )
                        .frame(width: CGFloat(180 + i * 60), height: CGFloat(180 + i * 60))
                        .rotationEffect(.degrees(ringRotation + Double(i * 40)))
                }

                Circle()
                    .fill(
                        RadialGradient(
                            colors: [Grimoire.candle.opacity(glowPulse ? 0.28 : 0.10), .clear],
                            center: .center,
                            startRadius: 20,
                            endRadius: 110
                        )
                    )
                    .frame(width: 220, height: 220)

                PentacleShape()
                    .stroke(Grimoire.candle.opacity(0.55), lineWidth: 1.5)
                    .frame(width: 120, height: 120)
                    .rotationEffect(.degrees(-ringRotation * 0.3))

                // Theban glyphs orbiting the sigil ("ABC" rendered in Theban)
                Text("ABC")
                    .font(ThebanFont.of(size: 34))
                    .foregroundColor(Grimoire.glyphGlow)
                    .candleGlow()
            }
            .padding(.bottom, 100)

            VStack {
                Spacer()

                VStack(spacing: 16) {
                    Text("T H E B A N")
                        .font(.system(size: 13, weight: .light))
                        .tracking(10)
                        .foregroundColor(Grimoire.candle.opacity(0.6))

                    Text("SCRIPT")
                        .font(.system(size: 50, weight: .ultraLight))
                        .tracking(14)
                        .foregroundColor(Grimoire.moonSilver)

                    RunicDivider()
                        .frame(width: 200)

                    Text("魔女の文字")
                        .font(.system(size: 15, weight: .light, design: .serif))
                        .foregroundColor(Grimoire.sage.opacity(0.8))

                    Text("The Witches' Alphabet")
                        .font(.system(size: 12, weight: .light, design: .serif))
                        .italic()
                        .foregroundColor(Grimoire.sage.opacity(0.5))

                    Text("アグリッパの表より、1533年")
                        .font(.system(size: 10, weight: .light, design: .serif))
                        .foregroundColor(Grimoire.faint.opacity(0.5))

                    Text("From Agrippa's Table, 1533")
                        .font(.system(size: 9, weight: .light))
                        .italic()
                        .foregroundColor(Grimoire.faint.opacity(0.35))
                }
                .opacity(titleReveal ? 1 : 0)

                Spacer()

                Text("Tap to Enter")
                    .font(.system(size: 13, weight: .light))
                    .foregroundColor(Grimoire.candle.opacity(glowPulse ? 0.6 : 0.25))
                    .padding(.bottom, 50)
            }
        }
        .onTapGesture { onOpen() }
        .onAppear {
            withAnimation(.linear(duration: 34).repeatForever(autoreverses: false)) {
                ringRotation = 360
            }
            withAnimation(.easeInOut(duration: 2.6).repeatForever(autoreverses: true)) {
                glowPulse = true
            }
            withAnimation(.easeIn(duration: 1.5)) {
                titleReveal = true
            }
        }
    }
}

// MARK: - Pentacle (5-pointed star)
struct PentacleShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let radius = min(rect.width, rect.height) / 2
        let points = (0..<5).map { i -> CGPoint in
            let angle = (CGFloat(i) * 4 * .pi / 5) - .pi / 2
            return CGPoint(
                x: center.x + radius * cos(angle),
                y: center.y + radius * sin(angle)
            )
        }
        path.move(to: points[0])
        for i in 1..<5 { path.addLine(to: points[i]) }
        path.closeSubpath()
        return path
    }
}

#Preview { ContentView(screenshotIndex: 0) }

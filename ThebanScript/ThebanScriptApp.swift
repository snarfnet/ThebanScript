import SwiftUI

@main
struct ThebanScriptApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(screenshotIndex: {
                let args = CommandLine.arguments
                if args.contains("SCREENSHOT_MODE_2") { return 2 }
                if args.contains("SCREENSHOT_MODE_3") { return 3 }
                if args.contains("SCREENSHOT_MODE") || args.contains("SCREENSHOT_MODE_1") { return 1 }
                return 0
            }())
            .preferredColorScheme(.dark)
        }
    }
}

import AVFoundation
import SwiftUI
import WebKit

@main
struct FoothoopApp: App {
    init() {
        // Mixes with the player's music and follows the silent switch.
        try? AVAudioSession.sharedInstance().setCategory(.ambient)
    }

    var body: some Scene {
        WindowGroup {
            GameView()
                .ignoresSafeArea()
                .background(Color(red: 0.17, green: 0.10, blue: 0.06))
                .statusBarHidden()
                .persistentSystemOverlays(.hidden)
                .defersSystemGestures(on: .bottom)
        }
    }
}

struct GameView: UIViewRepresentable {
    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.userContentController.add(context.coordinator, name: "haptic")

        let web = WKWebView(frame: .zero, configuration: config)
        web.navigationDelegate = context.coordinator
        web.isOpaque = false
        web.backgroundColor = UIColor(red: 0.17, green: 0.10, blue: 0.06, alpha: 1)
        web.scrollView.isScrollEnabled = false
        web.scrollView.bounces = false
        // The page pads itself with env(safe-area-inset-*), including the side strip on iPhone Duo.
        web.scrollView.contentInsetAdjustmentBehavior = .never

        if let page = Bundle.main.url(forResource: "index", withExtension: "html") {
            web.loadFileURL(page, allowingReadAccessTo: page.deletingLastPathComponent())
        }
        return web
    }

    func updateUIView(_ web: WKWebView, context: Context) {}

    final class Coordinator: NSObject, WKScriptMessageHandler, WKNavigationDelegate {
        private let light = UIImpactFeedbackGenerator(style: .light)
        private let heavy = UIImpactFeedbackGenerator(style: .heavy)
        private let result = UINotificationFeedbackGenerator()

        func userContentController(_ controller: WKUserContentController, didReceive message: WKScriptMessage) {
            switch message.body as? String {
            case "kick": light.impactOccurred()
            case "rim": heavy.impactOccurred(intensity: 0.6)
            case "score": result.notificationOccurred(.success)
            default: break
            }
        }

        // iOS can end the page's process in the background; load the game again when it does.
        func webViewWebContentProcessDidTerminate(_ web: WKWebView) { web.reload() }
    }
}

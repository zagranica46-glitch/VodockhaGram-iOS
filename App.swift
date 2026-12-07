import SwiftUI
import WebKit
@main
struct VodockhaGramApp: App {
    var body: some Scene {
        WindowGroup { WebView().ignoresSafeArea().preferredColorScheme(.dark) }
    }
}
struct WebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let w = WKWebView()
        w.isOpaque = false; w.backgroundColor = .black
        if let u = Bundle.main.url(forResource: "ui", withExtension: "html") {
            w.loadFileURL(u, allowingReadAccessTo: u.deletingLastPathComponent())
        }
        return w
    }
    func updateUIView(_ u: WKWebView, context: Context) {}
}

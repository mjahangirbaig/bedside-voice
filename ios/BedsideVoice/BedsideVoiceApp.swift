import SwiftUI
import WebKit
import AVFoundation

/// Bedside Voice for iPad: the same web app (index.html), bundled inside a native
/// app so it works fully offline. Speech goes through the iPad's own voices.
@main
struct BedsideVoiceApp: App {
    init() {
        // Speak even when the iPad is set to silent, and lower other audio while speaking.
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .spokenAudio, options: [.duckOthers])
        try? AVAudioSession.sharedInstance().setActive(true)
    }

    var body: some Scene {
        WindowGroup {
            BoardView()
                .ignoresSafeArea()
                // Keep the screen on at the bedside: the patient should never face a lock screen.
                .onAppear { UIApplication.shared.isIdleTimerDisabled = true }
        }
    }
}

struct BoardView: UIViewRepresentable {
    func makeCoordinator() -> Speaker { Speaker() }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.userContentController.add(context.coordinator, name: "bvSpeak")
        config.mediaTypesRequiringUserActionForPlayback = []

        let web = WKWebView(frame: .zero, configuration: config)
        web.isOpaque = false
        web.backgroundColor = UIColor(red: 0.06, green: 0.09, blue: 0.16, alpha: 1)
        web.scrollView.bounces = false
        web.scrollView.contentInsetAdjustmentBehavior = .never
        if #available(iOS 16.4, *) { web.isInspectable = true }

        if let dir = Bundle.main.url(forResource: "Web", withExtension: nil) {
            web.loadFileURL(dir.appendingPathComponent("index.html"), allowingReadAccessTo: dir)
        }
        return web
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}

/// Receives `{ text, rate, volume, voice }` from the page and speaks it.
/// An empty text just stops the current speech.
@MainActor
final class Speaker: NSObject, WKScriptMessageHandler {
    private let synth = AVSpeechSynthesizer()

    func userContentController(_ controller: WKUserContentController, didReceive message: WKScriptMessage) {
        guard let body = message.body as? [String: Any] else { return }
        synth.stopSpeaking(at: .immediate)
        guard let text = body["text"] as? String, !text.isEmpty else { return }

        let utterance = AVSpeechUtterance(string: text)
        // The page uses web speech rates (1.0 = normal); the iPad's normal rate is 0.5.
        let webRate = (body["rate"] as? Double) ?? 0.9
        let rate = Float(webRate) * AVSpeechUtteranceDefaultSpeechRate
        utterance.rate = min(max(rate, AVSpeechUtteranceMinimumSpeechRate), AVSpeechUtteranceMaximumSpeechRate)
        utterance.volume = Float((body["volume"] as? Double) ?? 1)

        if let id = body["voice"] as? String, !id.isEmpty, let voice = AVSpeechSynthesisVoice(identifier: id) {
            utterance.voice = voice
        } else {
            utterance.voice = AVSpeechSynthesisVoice(language: AVSpeechSynthesisVoice.currentLanguageCode())
        }
        synth.speak(utterance)
    }
}

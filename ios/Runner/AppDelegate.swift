import AVFoundation
import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private let backgroundAudioPlayer = BackgroundAudioPlayer()

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    let channel = FlutterMethodChannel(
      name: "flutter03ebook/background_music",
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )

    channel.setMethodCallHandler { [weak self] call, result in
      guard let self else {
        result(FlutterError(code: "audio_unavailable", message: "Audio player is unavailable.", details: nil))
        return
      }

      switch call.method {
      case "play":
        let arguments = call.arguments as? [String: Any]
        let asset = arguments?["asset"] as? String ?? "assets/audio/tech_bg.mp3"
        self.backgroundAudioPlayer.play(asset: asset) { error in
          DispatchQueue.main.async {
            if let error {
              result(
                FlutterError(
                  code: "audio_playback_failed",
                  message: error.localizedDescription,
                  details: nil
                )
              )
            } else {
              result(nil)
            }
          }
        }
      case "pause":
        self.backgroundAudioPlayer.pause()
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }
}

private final class BackgroundAudioPlayer: NSObject {
  private let audioQueue = DispatchQueue(label: "flutter03ebook.backgroundAudioPlayer")
  private var player: AVQueuePlayer?
  private var looper: AVPlayerLooper?
  private var loadedURL: URL?

  func play(asset: String, completion: @escaping (Error?) -> Void) {
    audioQueue.async { [weak self] in
      guard let self else {
        completion(nil)
        return
      }

      do {
        let url = try self.audioURL(for: asset)

        if self.loadedURL != url {
          let item = AVPlayerItem(url: url)
          let player = AVQueuePlayer()

          self.looper = AVPlayerLooper(player: player, templateItem: item)
          self.player = player
          self.loadedURL = url
        }

        try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        try AVAudioSession.sharedInstance().setActive(true)

        self.player?.volume = 1.0
        self.player?.play()

        completion(nil)
      } catch {
        completion(error)
      }
    }
  }

  func pause() {
    audioQueue.async { [weak self] in
      self?.player?.pause()
    }
  }

  private func audioURL(for asset: String) throws -> URL {
    let normalizedAsset = asset.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
    let candidates = [
      Bundle.main.bundleURL
        .appendingPathComponent("Frameworks/App.framework/flutter_assets")
        .appendingPathComponent(normalizedAsset),
      Bundle.main.bundleURL
        .appendingPathComponent("Frameworks/App.framework/flutter_assets/assets/audio/tech_bg.mp3"),
      Bundle.main.bundleURL
        .appendingPathComponent("flutter_assets")
        .appendingPathComponent(normalizedAsset),
    ]

    for candidate in candidates where FileManager.default.fileExists(atPath: candidate.path) {
      return candidate
    }

    throw NSError(
      domain: "flutter03ebook.audio",
      code: 404,
      userInfo: [
        NSLocalizedDescriptionKey: "找不到音檔：\(normalizedAsset)。請確認 pubspec.yaml 有註冊 assets/audio/tech_bg.mp3。"
      ]
    )
  }
}

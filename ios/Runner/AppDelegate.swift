import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private let channelName = "com.mostafayasser.alribat/incoming_file"
  // Hard native byte cap matching ProjectSharePackage.maxRawJsonBytes (512 KB).
  private let maxFileBytes = 512 * 1024

  private var fileChannel: FlutterMethodChannel?
  private var pendingPayload: [String: String]?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "IncomingProjectFilePlugin")
    if let messenger = registrar?.messenger() {
      let channel = FlutterMethodChannel(name: channelName, binaryMessenger: messenger)
      channel.setMethodCallHandler { [weak self] call, result in
        guard call.method == "consumePendingFile" else {
          result(FlutterMethodNotImplemented)
          return
        }
        result(self?.pendingPayload)
        self?.pendingPayload = nil
      }
      self.fileChannel = channel
    }
  }

  override func application(
    _ app: UIApplication,
    open url: URL,
    options: [UIApplication.OpenURLOptionsKey: Any] = [:]
  ) -> Bool {
    guard url.pathExtension.lowercased() == "ribat" else {
      return super.application(app, open: url, options: options)
    }

    let didStart = url.startAccessingSecurityScopedResource()
    defer {
      if didStart { url.stopAccessingSecurityScopedResource() }
    }

    let payload: [String: String]
    if let values = try? url.resourceValues(forKeys: [.fileSizeKey]),
       let size = values.fileSize,
       size > maxFileBytes {
      payload = ["error": "too_large"]
    } else if let data = try? Data(contentsOf: url),
              data.count <= maxFileBytes,
              let content = String(data: data, encoding: .utf8) {
      payload = ["content": content]
    } else {
      payload = ["error": "invalid"]
    }

    if let channel = fileChannel {
      channel.invokeMethod("onIncomingFile", arguments: payload)
    } else {
      pendingPayload = payload
    }
    return true
  }
}

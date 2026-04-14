import Flutter
import UIKit
import AVFoundation

public class SmartMediaProcessorPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "smart_media_processor", binaryMessenger: registrar.messenger())
    let instance = SmartMediaProcessorPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    if call.method == "generateThumbnail" {
        if let args = call.arguments as? [String: Any],
           let videoPath = args["videoPath"] as? String {

            let thumbnailPath = generateThumbnail(path: videoPath)
            result(thumbnailPath)
        } else {
            result(FlutterError(code: "ERROR", message: "Invalid arguments", details: nil))
        }
    } else {
        result(FlutterMethodNotImplemented)
    }
  }

  private func generateThumbnail(path: String) -> String? {
    let asset = AVAsset(url: URL(fileURLWithPath: path))
    let generator = AVAssetImageGenerator(asset: asset)

    do {
        let cgImage = try generator.copyCGImage(at: CMTime(seconds: 1, preferredTimescale: 60), actualTime: nil)
        let uiImage = UIImage(cgImage: cgImage)

        let data = uiImage.jpegData(compressionQuality: 1.0)
        let filePath = NSTemporaryDirectory() + "thumb.jpg"

        FileManager.default.createFile(atPath: filePath, contents: data, attributes: nil)

        return filePath
    } catch {
        return nil
    }
  }
}
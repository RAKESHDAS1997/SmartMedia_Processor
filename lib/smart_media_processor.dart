import 'package:flutter/services.dart';
import 'smart_media_processor_platform_interface.dart';

class SmartMediaProcessor {
  Future<String?> getPlatformVersion() {
    return SmartMediaProcessorPlatform.instance.getPlatformVersion();
  }

  static const MethodChannel _channel = MethodChannel('smart_media_processor');

      // static const EventChannel _eventChannel =
      // EventChannel('smart_media_processor_progress');

      

  static Future<String?> generateThumbnail(String videoPath) async {
    try {
      final String? path = await _channel.invokeMethod(
        'generateThumbnail',
        {"videoPath": videoPath},
      );
      return path;
      
    } catch (e) {
      print("Error: $e");
      return null;
    }
  }

}
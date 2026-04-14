import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'smart_media_processor_platform_interface.dart';

/// An implementation of [SmartMediaProcessorPlatform] that uses method channels.
class MethodChannelSmartMediaProcessor extends SmartMediaProcessorPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('smart_media_processor');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}

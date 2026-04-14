import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'smart_media_processor_method_channel.dart';

abstract class SmartMediaProcessorPlatform extends PlatformInterface {
  /// Constructs a SmartMediaProcessorPlatform.
  SmartMediaProcessorPlatform() : super(token: _token);

  static final Object _token = Object();

  static SmartMediaProcessorPlatform _instance = MethodChannelSmartMediaProcessor();

  /// The default instance of [SmartMediaProcessorPlatform] to use.
  ///
  /// Defaults to [MethodChannelSmartMediaProcessor].
  static SmartMediaProcessorPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [SmartMediaProcessorPlatform] when
  /// they register themselves.
  static set instance(SmartMediaProcessorPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}

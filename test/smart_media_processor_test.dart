import 'package:flutter_test/flutter_test.dart';
import 'package:smart_media_processor/smart_media_processor.dart';
import 'package:smart_media_processor/smart_media_processor_platform_interface.dart';
import 'package:smart_media_processor/smart_media_processor_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockSmartMediaProcessorPlatform
    with MockPlatformInterfaceMixin
    implements SmartMediaProcessorPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final SmartMediaProcessorPlatform initialPlatform = SmartMediaProcessorPlatform.instance;

  test('$MethodChannelSmartMediaProcessor is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelSmartMediaProcessor>());
  });

  test('getPlatformVersion', () async {
    SmartMediaProcessor smartMediaProcessorPlugin = SmartMediaProcessor();
    MockSmartMediaProcessorPlatform fakePlatform = MockSmartMediaProcessorPlatform();
    SmartMediaProcessorPlatform.instance = fakePlatform;

    expect(await smartMediaProcessorPlugin.getPlatformVersion(), '42');
  });
}

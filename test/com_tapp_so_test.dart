import 'package:flutter_test/flutter_test.dart';
import 'package:com_tapp_so/com_tapp_so.dart';
import 'package:com_tapp_so/com_tapp_so_platform_interface.dart';
import 'package:com_tapp_so/com_tapp_so_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockComTappSoPlatform
    with MockPlatformInterfaceMixin
    implements ComTappSoPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final ComTappSoPlatform initialPlatform = ComTappSoPlatform.instance;

  test('$MethodChannelComTappSo is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelComTappSo>());
  });

  test('getPlatformVersion', () async {
    ComTappSo comTappSoPlugin = ComTappSo();
    MockComTappSoPlatform fakePlatform = MockComTappSoPlatform();
    ComTappSoPlatform.instance = fakePlatform;

    expect(await comTappSoPlugin.getPlatformVersion(), '42');
  });
}

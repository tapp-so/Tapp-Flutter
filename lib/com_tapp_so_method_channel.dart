import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'com_tapp_so_platform_interface.dart';

/// An implementation of [ComTappSoPlatform] that uses method channels.
class MethodChannelComTappSo extends ComTappSoPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('com.tapp.so/methods');

  @override
  Future<String?> getPlatformVersion() async {
    final version =
        await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}

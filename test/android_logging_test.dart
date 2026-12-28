import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Android logs only static messages or the method name', () {
    expect(unsafeLogs(), isEmpty);
  });
}

List<String> unsafeLogs() {
  final source = File(
    'android/src/main/kotlin/com/tapp/so/ComTappSoPlugin.kt',
  ).readAsLinesSync();
  final logCall = RegExp(r'\b(?:Log\s*\.\s*\w+|print(?:ln)?)\s*\(');
  final safeLog = RegExp(
    r'^Log\.[diwev]\(TAG, "(?:[\w .()]+|onMethodCall: \$\{call\.method\})"\)$',
  );

  return source.where(logCall.hasMatch).where((line) {
    return !safeLog.hasMatch(line.trim()) ||
        line.toLowerCase().contains('token');
  }).toList();
}

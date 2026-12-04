import 'package:flutter/foundation.dart';

String get platformLabel {
  if (kIsWeb) return 'Web';
  return defaultTargetPlatform.name;
}

bool get isMobileNative =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);

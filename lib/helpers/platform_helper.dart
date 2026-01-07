import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;

class PlatformHelper {
  // MOBILE
  static bool get isIOS => Platform.isIOS;
  static bool get isAndroid => Platform.isAndroid;

  // DESKTOP
  static bool get isMacOS => Platform.isMacOS;
  static bool get isWindows => Platform.isWindows;
  static bool get isLinux => Platform.isLinux;

  // WEB
  static bool get isWeb => kIsWeb;

  // MOBILE
  static bool get isMobile {
    return isIOS || isAndroid;
  }

  // DESKTOP
  static bool get isDesktop {
    return isMacOS || isWindows || isLinux;
  }

  // GET PLATFORM NAME
  static String get currentPlatform {
    if (isWeb) return 'Web';
    if (isIOS) return 'iOS';
    if (isAndroid) return 'Android';
    if (isMacOS) return 'macOS';
    if (isWindows) return 'Windows';
    if (isLinux) return 'Linux';
    return 'Unknown';
  }
}

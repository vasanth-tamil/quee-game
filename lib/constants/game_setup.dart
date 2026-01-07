import 'package:flame/flame.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:quee_game/helpers/platform_helper.dart';

class GameSetup {
  static double width = 420;
  static double height = 840;
  static bool center = true;

  Future<void> windowSetup() async {
    // await windowManager.ensureInitialized();
    //
    // Size windowSize = await windowManager.getSize();
    //
    // WindowOptions windowOptions = WindowOptions(
    //   minimumSize: Size(width, height),
    //   // maximumSize: Size(800, 300),
    //   size: Size(windowSize.width, windowSize.height),
    //   center: center,
    //   backgroundColor: Colors.transparent,
    //   skipTaskbar: false,
    //   titleBarStyle: TitleBarStyle.normal,
    // );
    // windowManager.waitUntilReadyToShow(windowOptions, () async {
    //   await windowManager.show();
    //   await windowManager.focus();
    // });
  }

  Future<void> linusSetup() async {}

  Future<void> androidSetup() async {}

  Future<void> iosSetup() async {}

  Future<void> webSetup() async {}

  Future<void> coreSetup() async {
    // WIDGETS INITIALIZE
    WidgetsFlutterBinding.ensureInitialized();

    // LOAD .env
    await dotenv.load(fileName: ".env");

    // INITIALIZE get_storage
    // await GetStorage.init();

    // FLAME SETUP
    Flame.device.fullScreen();
    Flame.device.setLandscape();
  }

  Future<void> initialize() async {
    // CORE SETUPS
    await coreSetup();

    // SETUP FOR EACH PLATFORM
    if (PlatformHelper.isWindows) {
      await windowSetup();
    } else if (PlatformHelper.isLinux) {
      await linusSetup();
    } else if (PlatformHelper.isAndroid) {
      await androidSetup();
    } else if (PlatformHelper.isIOS) {
      await iosSetup();
    } else if (PlatformHelper.isWeb) {
      await webSetup();
    } else {
      throw Exception('Unsupported platform');
    }
  }
}

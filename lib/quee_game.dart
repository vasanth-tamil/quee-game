import 'dart:async';
import 'dart:ui';
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:quee_game/constants/game_colors.dart';
import 'package:quee_game/levels/level.dart';

class QueeGame extends FlameGame {
  late final CameraComponent cam;
  final _world = Level();

  @override
  Color backgroundColor() => GameColors.gameBackgroundColor;

  @override
  FutureOr<void> onLoad() {
    cam = CameraComponent.withFixedResolution(
      width: 640,
      height: 360,
      world: _world,
    );
    cam.viewfinder.anchor = Anchor.topLeft;

    addAll([cam, _world]);
    return super.onLoad();
  }
}

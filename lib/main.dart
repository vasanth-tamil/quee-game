import 'package:flame/game.dart';
import 'package:quee_game/constants/game_setup.dart';
import 'package:quee_game/quee_game.dart';
import 'package:flutter/material.dart';

void main() async {
  // GAME SETUP
  await GameSetup().initialize();

  QueeGame queeGame = QueeGame();
  return runApp(GameWidget(game: queeGame));
}

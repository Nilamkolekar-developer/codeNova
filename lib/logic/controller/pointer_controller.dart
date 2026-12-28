import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Keeps the mouse position for the moving stars and the orbit.
/// Values go from -0.5 to 0.5, so the centre of the screen is zero.
class PointerController extends GetxController {
  Offset position = Offset.zero;

  void update2D(Offset local, Size size) {
    if (size.isEmpty) return;
    position = Offset(
      local.dx / size.width - 0.5,
      local.dy / size.height - 0.5,
    );
  }
}

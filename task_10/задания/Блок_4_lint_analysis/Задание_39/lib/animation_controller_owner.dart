import 'package:flutter/animation.dart';

class AnimationControllerOwner {
  AnimationControllerOwner(this.controller);

  final AnimationController controller;

  void dispose() {
    controller.dispose();
  }
}

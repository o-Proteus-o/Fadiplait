import 'dart:async';

import 'package:fadiplait/Routes/app_routes.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  // Reactive variable for opacity (0.0 to 1.0)
  final opacity = 0.0.obs;

  @override
  void onInit() {
    super.onInit();

    // Start fade-in animation first
    animateFadeIn().then((_) {
      // After fade-in completes, wait 1.5 seconds, then fade out and navigate
      Future.delayed(const Duration(milliseconds: 1500), () {
        fadeOutAndNavigate();
      });
    });
  }

  Future<void> animateFadeIn() async {
    // Reset opacity to 0
    opacity.value = 0.0;

    // Use a simple timer-based animation and return a future
    const duration = Duration(seconds: 1);
    const steps = 30; // 60 steps for smooth animation
    final stepDuration = duration ~/ steps;

    final completer = Completer<void>();

    for (var i = 0; i <= steps; i++) {
      Future.delayed(stepDuration * i, () {
        opacity.value = i / steps;
        if (i == steps) {
          completer.complete(); // Signal that fade-in is complete
        }
      });
    }

    return completer.future;
  }

  void fadeOutAndNavigate() {
    // Fade out over 2.5 seconds (significantly increased from 1.2 seconds)
    const duration = Duration(milliseconds: 2000);
    const steps = 60; // 60 steps for smoother animation
    final stepDuration = duration ~/ steps;

    for (var i = 0; i <= steps; i++) {
      Future.delayed(stepDuration * i, () {
        opacity.value = 1.0 - i / steps;
        if (i == steps) {
          Get.offAllNamed(AppRoutes.login);
        }
      });
    }
  }
}

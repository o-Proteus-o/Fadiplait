import 'package:fadiplait/Features/Start/Splash/controller/splash_ontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashViewSreen extends StatelessWidget {
  const SplashViewSreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SplashController());
    return Scaffold(
      body: Obx(
        () => AnimatedOpacity(
          opacity: controller.opacity.value,
          duration: const Duration(milliseconds: 200),
          child: Center(child: Image.asset("assets/Logo/logo.png")),
        ),
      ),
    );
  }
}

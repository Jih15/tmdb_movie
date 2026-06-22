import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedBuilder(
                    animation: controller.animationController,
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: controller.rotation.value,
                        child: Transform.scale(
                          scale: controller.scale.value,
                          child: child,
                        ),
                      );
                    },
                    child: SizedBox(
                      width: 140,
                      child: Image.asset('assets/images/logo.png'),
                    ),
                  ),
                  const Text(
                    'TMDB',
                    style: TextStyle(fontSize: 44, fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ),
        
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: SizedBox(
                // width: 100,
                height: 24,
                child: Image.asset('assets/images/logo2.png')
              ),
            ),
          ],
        ),
      ),
    );
  }
}

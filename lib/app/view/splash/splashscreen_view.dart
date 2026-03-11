import 'package:aifer_machinetask/app/controller/splash/splash_controller.dart';
import 'package:aifer_machinetask/core/style/app_text_styles.dart';
import 'package:aifer_machinetask/core/style/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  final SplashController controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteClr,
      body: Center(
        child: TweenAnimationBuilder(
          tween: Tween<double>(begin: 0.5, end: 1.0),
          duration: const Duration(milliseconds: 800),
          curve: Curves.elasticOut,
          builder: (context, double value, child) {
            return Transform.scale(
              scale: value,
              child: child,
            );
          },
          child: Text(
            "AIFER",
            style: appTextStyle_700_14.copyWith(color:tealClr,fontSize: 40)
          ),
        ),
      ),
    );
  }
}
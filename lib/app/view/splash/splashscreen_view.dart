import 'package:aifer_machinetask/app/view/dashboard/dashboard_view.dart';
import 'package:aifer_machinetask/core/style/app_text_styles.dart';
import 'package:aifer_machinetask/core/style/colors.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    navigateToDashboard();
  }

  void navigateToDashboard() {
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const DashboardView(),
        ),
      );
    });
  }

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
            style: appTextStyle_700_14.copyWith(
              color: tealClr,
              fontSize: 40,
            ),
          ),
        ),
      ),
    );
  }
}
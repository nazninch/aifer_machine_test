import 'package:aifer_machinetask/app/view/dashboard/dashboard_view.dart';
import 'package:aifer_machinetask/app/view/splash/splashscreen_view.dart';
import 'package:aifer_machinetask/core/style/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: whiteClr
      ),
      title: 'Machine Task',
      home: SplashScreen(),
    );
  }
}

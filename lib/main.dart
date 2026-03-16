import 'package:aifer_machinetask/app/controller/dashboard/dashboard_controller.dart';
import 'package:aifer_machinetask/app/view/splash/splashscreen_view.dart';
import 'package:aifer_machinetask/core/style/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => DashboardProvider())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Machine Task',
      theme: ThemeData(scaffoldBackgroundColor: whiteClr),
      home: SplashScreen(),
    );
  }
}

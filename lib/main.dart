import 'package:flutter/material.dart';
import 'package:machinetest_jaseela/app/authentication/presentation/splash/splash_screen.dart';
import 'package:machinetest_jaseela/core/navigators/page_navigator.dart';
import 'package:machinetest_jaseela/core/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Foodgo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      navigatorKey: NavigationService.navigatorKey,
      home: const SplashScreen(),
    );
  }
}

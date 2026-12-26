import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/theme.dart';
import 'screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const RyZeApp());
}

class RyZeApp extends StatelessWidget {
  const RyZeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RyZe',
      debugShowCheckedModeBanner: false,
      theme: RyZeTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}

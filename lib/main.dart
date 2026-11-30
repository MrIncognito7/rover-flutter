import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'pages/sign_in_page.dart';
import 'theme/rover_colors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarDividerColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: RoverColors.background,
        fontFamily: 'Poppins',
        colorScheme: const ColorScheme.dark(
          primary: RoverColors.lavender,
          surface: RoverColors.surface,
        ),
      ),
      home: const SignInPage(),
    );
  }
}

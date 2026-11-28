import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final isDesktop = !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
       defaultTargetPlatform == TargetPlatform.linux ||
       defaultTargetPlatform == TargetPlatform.macOS);

  if (!isDesktop) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  static final ValueNotifier<ThemeMode> themeNotifier =
      ValueNotifier<ThemeMode>(ThemeMode.dark);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: MyApp.themeNotifier,
      builder: (_, currentMode, __) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'ESP Home',
          themeMode: currentMode,
          theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.light,
            scaffoldBackgroundColor: const Color(0xFFF0F4F8),
            cardColor: Colors.white,
            colorScheme: const ColorScheme.light(
              primary: Color(0xFFF59E0B), // Warm Gold Accent
              secondary: Color(0xFF6366F1), // Electric Indigo Accent
              tertiary: Color(0xFF10B981), // Emerald Teal Auto Accent
              surface: Colors.white,
              onSurface: Color(0xFF0F172A),
              surfaceContainerHighest: Color(0xFFE2E8F0),
              outline: Color(0xFFCBD5E1),
            ),
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF0B0F19),
            cardColor: const Color(0xFF161D2F),
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFFF59E0B), // Warm Gold Accent
              secondary: Color(0xFF6366F1), // Electric Indigo Accent
              tertiary: Color(0xFF10B981), // Emerald Teal Auto Accent
              surface: Color(0xFF161D2F),
              onSurface: Colors.white,
              surfaceContainerHighest: Color(0xFF1E293B),
              outline: Color(0xFF3B4E77),
            ),
          ),
          home: const SplashScreen(),
        );
      },
    );
  }
}

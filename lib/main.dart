import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:joomia/screens/root_screen.dart';
import 'package:joomia/screens/auth/register_screen.dart';
import 'package:provider/provider.dart';
import 'package:joomia/providers/theme_provider.dart';
import 'package:joomia/providers/item_provider.dart';
import 'package:joomia/providers/user_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final themeProvider = ThemeProvider();
  await themeProvider.init();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => themeProvider),
        ChangeNotifierProvider(create: (_) => ItemProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            theme: themeProvider.lightTheme,
            darkTheme: themeProvider.darkThemeData,
            themeMode: themeProvider.themeMode,
            home: RootScreen(),
            routes: {
              RegisterScreen.routName: (context) => const RegisterScreen(),
            },
          );
        },
      ),
    ),
  );
}

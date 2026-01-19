import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:joomia/screens/root_screen.dart';
import 'package:joomia/screens/auth/login_screen.dart';
import 'package:joomia/screens/auth/register_screen.dart';
import 'package:joomia/screens/admin_dashboard_screen.dart';
import 'package:joomia/providers/user_provider.dart';
import 'package:provider/provider.dart';
import 'package:joomia/providers/theme_provider.dart';
import 'package:joomia/providers/item_provider.dart';
import 'package:joomia/providers/user_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final themeProvider = ThemeProvider();
  await themeProvider.init();
  final userProvider = UserProvider();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: themeProvider),
        ChangeNotifierProvider(create: (_) => ItemProvider()),
        ChangeNotifierProvider.value(value: userProvider),
      ],
      child: Consumer2<ThemeProvider, UserProvider>(
        builder: (context, themeProvider, userProvider, child) {
          // Check if user is logged in
          Widget homeScreen;
          if (userProvider.isLoggedIn) {
            if (userProvider.isAdmin) {
              homeScreen = const AdminDashboardScreen();
            } else {
              homeScreen = RootScreen();
            }
          } else {
            homeScreen = const LoginScreen();
          }

          return MaterialApp(
            theme: themeProvider.lightTheme,
            darkTheme: themeProvider.darkThemeData,
            themeMode: themeProvider.themeMode,
            home: homeScreen,
            routes: {
              LoginScreen.routeName: (context) => const LoginScreen(),
              RegisterScreen.routeName: (context) => const RegisterScreen(),
              AdminDashboardScreen.routeName: (context) =>
                  const AdminDashboardScreen(),
              RootScreen.routeName: (context) => RootScreen(),
            },
          );
        },
      ),
    ),
  );
}

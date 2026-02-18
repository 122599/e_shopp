import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/root_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/admin_dashboard_screen.dart';
import 'screens/payment_screen.dart';
import 'providers/user_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/item_provider.dart';
import 'package:provider/provider.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'services/stripe_service.dart';
import 'services/mpesa_service.dart'; // ← Add this import

const String cloudName = 'dhatgv7gh';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    print('Firebase initialized successfully');
  } catch (e) {
    print('Firebase initialization error: $e');
  }

  // Initialize M-Pesa (sandbox credentials setup)
  // Note: Uncomment below if MpesaService.initialize() is implemented
  // try {
  //   await MpesaService.initialize();
  //   print('M-Pesa sandbox credentials set successfully');
  // } catch (e) {
  //   print('M-Pesa initialization failed: $e');
  // }

  // Initialize Stripe
  try {
    Stripe.publishableKey = StripeService.publishableKey;
    print('Stripe publishable key set');
  } catch (e) {
    print('Stripe initialization error: $e');
  }

  final themeProvider = ThemeProvider();
  try {
    await themeProvider.init();
  } catch (e) {
    print('Theme init error: $e');
  }

  final userProvider = UserProvider();

  // Initialize user provider after Firebase is ready
  try {
    await userProvider.initialize();
  } catch (e) {
    print('User provider init error: $e');
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: themeProvider),
        ChangeNotifierProvider(create: (_) => ItemProvider()),
        ChangeNotifierProvider.value(value: userProvider),
      ],
      child: Consumer2<ThemeProvider, UserProvider>(
        builder: (context, themeProvider, userProvider, child) {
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
            title: 'Joomia',
            theme: themeProvider.lightTheme,
            debugShowCheckedModeBanner: false,
            darkTheme: themeProvider.darkThemeData,
            themeMode: themeProvider.themeMode,
            home: homeScreen,
            routes: {
              LoginScreen.routeName: (context) => const LoginScreen(),
              RegisterScreen.routeName: (context) => const RegisterScreen(),
              AdminDashboardScreen.routeName: (context) =>
                  const AdminDashboardScreen(),
              RootScreen.routeName: (context) => RootScreen(),
              PaymentScreen.routeName: (context) {
                final args = ModalRoute.of(context)?.settings.arguments;
                double amount = 0.0;
                if (args != null) {
                  if (args is double) {
                    amount = args;
                  } else if (args is int) {
                    amount = args.toDouble();
                  } else if (args is num) {
                    amount = args.toDouble();
                  }
                }
                return PaymentScreen(amount: amount);
              },
            },
          );
        },
      ),
    ),
  );
}
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'providers/auth_provider.dart';
import 'providers/contact_provider.dart';
import 'providers/settings_provider.dart';
import 'providers/safety_provider.dart';
import 'utils/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/registration_screen.dart';
import 'screens/dashboard/bottom_nav_screen.dart';
import 'screens/contacts/add_contact_screen.dart';
import 'screens/dashboard/notifications_screen.dart';

void main() {
  runApp(const SafetyApp());
}

class SafetyApp extends StatelessWidget {
  const SafetyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => ContactProvider()),
        ChangeNotifierProxyProvider2<SettingsProvider, ContactProvider, SafetyProvider>(
          create: (context) => SafetyProvider(
            Provider.of<SettingsProvider>(context, listen: false),
            Provider.of<ContactProvider>(context, listen: false),
          ),
          update: (_, settings, contacts, prev) => prev!..update(settings, contacts),
        ),
      ],
      child: MaterialApp.router(
        title: 'Safety App',
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        routerConfig: _router,
      ),
    );
  }
}

// Temporary Router Config until screens are made
final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegistrationScreen(),
    ),
    GoRoute(
      path: '/add-contact',
      builder: (context, state) => const AddContactScreen(),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationsScreen(),
    ),
    GoRoute(
      path: '/dashboard',
      builder: (context, state) => const BottomNavScreen(),
    ),
  ],
);

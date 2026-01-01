import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/splash.dart';
import 'screens/auth.dart';
import 'screens/role_select.dart';
import 'screens/home_dashboard.dart';
import 'screens/services_list.dart';
import 'screens/expert_profile.dart';
import 'screens/booking.dart';
import 'screens/payment_confirmation.dart';
import 'screens/sessions.dart';
import 'screens/profile.dart';

void main() {
  runApp(SheConnectApp());
}

class SheConnectApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SheConnect',
      theme: sheConnectTheme,
      initialRoute: '/',
      routes: {
        '/': (ctx) => SplashScreen(),
        '/onboarding': (ctx) => AuthScreen(),
        '/role': (ctx) => RoleSelectScreen(),
        '/home': (ctx) => HomeDashboard(),
        '/services': (ctx) => ServicesListScreen(),
        '/expert': (ctx) => ExpertProfileScreen(),
        '/book': (ctx) => BookingScreen(),
        '/payment': (ctx) => PaymentConfirmationScreen(),
        '/sessions': (ctx) => SessionsScreen(),
        '/profile': (ctx) => ProfileScreen(),
      },
    );
  }
}

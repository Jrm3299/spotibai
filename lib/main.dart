import 'package:flutter/material.dart';
import 'utils/app_theme.dart';
import 'screens/auth/welcome_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/auth/reset_password_screen.dart';
import 'screens/auth/verification_screen.dart';
import 'widgets/main_navigation_shell.dart';
import 'screens/main/now_playing_screen.dart';

void main() {
  runApp(const SpotibaiApp());
}

class SpotibaiApp extends StatelessWidget {
  const SpotibaiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SPOTIBAI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      builder: (context, child) {
        return Container(
          color: const Color(0xFF0A0D0A),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 412),
              child: child,
            ),
          ),
        );
      },
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/signup': (context) => const SignupScreen(),
        '/reset-password': (context) => const ResetPasswordScreen(),
        '/verify': (context) => const VerificationScreen(),
        '/main': (context) => const MainNavigationShell(),
        '/now-playing': (context) => const NowPlayingScreen(),
      },
    );
  }
}

import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../widgets/spotibai_logo.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/social_auth_buttons.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SpotibaiHeaderLogo(),
              const SizedBox(height: 28),
              const Text(
                'Create Your Account',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              const Text(
                'Start Building your Playlist for every moment',
                style: TextStyle(fontSize: 11, color: AppColors.textGrey),
              ),
              const SizedBox(height: 22),
              const SpotibaiTextField(
                label: 'Fullname',
                hintText: 'Your Name',
                prefixIcon: Icons.person_outline_rounded,
              ),
              const SizedBox(height: 14),
              const SpotibaiTextField(
                label: 'Email Address',
                hintText: 'name@gmail.com',
                prefixIcon: Icons.mail_outline_rounded,
              ),
              const SizedBox(height: 14),
              const SpotibaiTextField(
                label: 'Password',
                hintText: 'Enter Password',
                prefixIcon: Icons.lock_outline_rounded,
                isPassword: true,
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/reset-password'),
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(fontSize: 11, color: AppColors.linkBlue),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/verify'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttonGreen,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    'Create Account',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SocialAuthButtons(
                onSocialTap: () => Navigator.pushReplacementNamed(context, '/main'),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have account? ',
                    style: TextStyle(fontSize: 11, color: AppColors.textGrey),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pushReplacementNamed(context, '/main'),
                    child: const Text(
                      'Sign in',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.linkBlue,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

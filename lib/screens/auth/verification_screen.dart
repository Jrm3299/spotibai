import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../widgets/spotibai_logo.dart';
import '../../widgets/social_auth_buttons.dart';

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 24),
              const SpotibaiHeaderLogo(isCentered: true),
              const SizedBox(height: 28),
              const Text(
                'Enter the code we emailed you',
                style: TextStyle(fontSize: 12, color: AppColors.textGrey),
              ),
              const SizedBox(height: 6),
              const Text(
                'Sent to ***********gmail.com you need to\ncheck you spam folder.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textWhite,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  9,
                  (index) => Container(
                    width: 28,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.inputFill,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const TextField(
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      keyboardType: TextInputType.number,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                      decoration: InputDecoration(
                        counterText: '',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: 180,
                height: 42,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushReplacementNamed(context, '/main'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttonGreen,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SocialAuthButtons(
                onSocialTap: () => Navigator.pushReplacementNamed(context, '/main'),
              ),
              const Spacer(),
              const Text(
                'Already have account',
                style: TextStyle(fontSize: 11, color: AppColors.textWhite),
              ),
              GestureDetector(
                onTap: () => Navigator.pushReplacementNamed(context, '/main'),
                child: const Text(
                  'Log in',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textWhite,
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

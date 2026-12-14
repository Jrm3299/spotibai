import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class SocialAuthButtons extends StatelessWidget {
  final VoidCallback onSocialTap;

  const SocialAuthButtons({super.key, required this.onSocialTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'Continue with',
          style: TextStyle(fontSize: 11, color: AppColors.textGrey),
        ),
        const SizedBox(height: 12),
        _buildSocialButton(
          label: 'Google',
          icon: Icons.g_mobiledata_rounded,
          iconColor: Colors.redAccent,
          onTap: onSocialTap,
        ),
        const SizedBox(height: 10),
        _buildSocialButton(
          label: 'Facebook',
          icon: Icons.facebook_rounded,
          iconColor: const Color(0xFF1877F2),
          onTap: onSocialTap,
        ),
      ],
    );
  }

  Widget _buildSocialButton({
    required String label,
    required IconData icon,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 44,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
            side: const BorderSide(color: Color(0xFF262626)),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: iconColor, size: 22),
            const SizedBox(width: 10),
            Text(
              label,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}

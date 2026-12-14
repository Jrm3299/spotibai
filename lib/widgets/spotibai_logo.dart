import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class SpotibaiHeaderLogo extends StatelessWidget {
  final bool showTagline;
  final bool isCentered;

  const SpotibaiHeaderLogo({
    super.key,
    this.showTagline = true,
    this.isCentered = false,
  });

  @override
  Widget build(BuildContext context) {
    final logoCircle = Container(
      width: isCentered ? 48 : 36,
      height: isCentered ? 48 : 36,
      decoration: const BoxDecoration(
        color: AppColors.primaryGreen,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.cyclone_rounded,
        color: Colors.black,
        size: isCentered ? 30 : 22,
      ),
    );

    if (isCentered) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          logoCircle,
          const SizedBox(height: 10),
          const Text(
            'SPOTIBAI',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
              color: AppColors.textWhite,
            ),
          ),
        ],
      );
    }

    return Row(
      children: [
        logoCircle,
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'SPOTIBAI',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.0,
                color: AppColors.textWhite,
              ),
            ),
            if (showTagline)
              const Text(
                'Start Building your Playlist for every moment',
                style: TextStyle(
                  fontSize: 9,
                  color: AppColors.textGrey,
                ),
              ),
          ],
        ),
      ],
    );
  }
}

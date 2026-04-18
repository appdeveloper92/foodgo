import 'package:flutter/material.dart';

import '../../../core/theme/app_text_style.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Foodgo', style: AppTextStyle.logoStyle),
            Text('Order your favourite food!', style: AppTextStyle.h1),
          ],
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset('assets/images/user_profile.png', width: 50, height: 50, fit: BoxFit.cover),
        ),
      ],
    );
  }
}
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_style.dart';

class CategoryTabs extends StatelessWidget {
  const CategoryTabs({super.key});

  final List<String> categories = const ['All', 'Combos', 'Sliders', 'Classic'];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSpacing.categoryTabHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          bool isActive = index == 0;
          return Container(
            margin: const EdgeInsets.only(right: 10),
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
            decoration: BoxDecoration(
              color: isActive ? AppColors.primary : AppColors.greyLight,
              borderRadius: BorderRadius.circular(AppSpacing.radiusM),
            ),
            child: Text(
              categories[index],
              style: AppTextStyle.categoryItem.copyWith(
                color: isActive ? AppColors.white : AppColors.textLight,
              ),
            ),
          );
        },
      ),
    );
  }
}
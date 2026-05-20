import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class RatingBar extends StatelessWidget {
  const RatingBar({
    required this.label,
    required this.rating,
    super.key,
  });

  final String label;
  final double rating;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomText(
          label,
          color: AppColors.primaryColor,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),

        const SizedBox(width: 8),

        Expanded(
          child: LinearProgressIndicator(
            value: rating,
            backgroundColor: AppColors.ash,
            color: AppColors.primaryColor,
            minHeight: 5,
          ),
        ),
      ],
    );
  }
}
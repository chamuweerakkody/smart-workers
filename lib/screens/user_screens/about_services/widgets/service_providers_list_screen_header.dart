import 'package:flutter/material.dart';
import 'package:smart_workers/components/common_back_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ServiceProvidersListScreenHeader extends StatelessWidget {
  const ServiceProvidersListScreenHeader({
    required this.text,
    super.key,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            CommonBackButton(
              color: AppColors.darkBrown,
            ),
            SizedBox(width: 10),
            CustomText(text,
            color: AppColors.darkBrown,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            ),
          ],
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Divider(
          thickness: 2,
          color: AppColors.darkBrown,
        ),
      ),
      SizedBox(height: 5)
      ],
    );
  }
}
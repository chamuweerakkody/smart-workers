import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ProviderProfileTile extends StatelessWidget {
  const ProviderProfileTile({
    required this.leadingIcon,
    required this.tileText,
    this.iconColor = AppColors.primaryColor,
    this.tileTextColor = AppColors.primaryColor,
    this.onTap,
    super.key,
  });

  final IconData leadingIcon;
  final String tileText;
  final Color iconColor;
  final Color tileTextColor;
  final VoidCallback? onTap;



  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,      
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: ListTile(
           leading: Icon(
            leadingIcon,
            color: iconColor,
            size: 20,
            ),
            title: CustomText(
              tileText,
              color: tileTextColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              ),
              trailing: Icon(
                Icons.arrow_forward_ios_rounded,
                color: AppColors.primaryColor,
                size: 18,
                ),
        ),
      ),
    );
  }
}

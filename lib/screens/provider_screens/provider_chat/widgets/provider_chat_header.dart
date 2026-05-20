import 'package:flutter/material.dart';
import 'package:smart_workers/components/common_back_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ProviderChatHeader extends StatelessWidget {
  const ProviderChatHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: [
          CommonBackButton(),
          SizedBox(width: 3),
          Image.asset("assets/icons/profile.png", height: 55, width: 55),
          SizedBox(width: 10),
          CustomText(
            "John Silva",
            color: AppColors.primaryColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ],
      ),
    );
  }
}

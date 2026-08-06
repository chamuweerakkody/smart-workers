import 'package:flutter/material.dart';
import 'package:smart_workers/components/common_back_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/avatar_widget.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class UserChatHeader extends StatelessWidget {
  const UserChatHeader({
    required this.contactName,
    this.profilePicture = 'default',
    super.key,
  });

  final String contactName;
  final String profilePicture;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: [
          CommonBackButton(),
          const SizedBox(width: 3),
          AvatarWidget(
            avatarType: profilePicture,
            size: 55,
            iconSize: 32,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: CustomText(
              contactName,
              color: AppColors.primaryColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

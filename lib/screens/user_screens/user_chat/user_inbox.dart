import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/screens/user_screens/user_chat/widgets/inbox_card.dart.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class UserInbox extends StatefulWidget {
  const UserInbox({super.key});

  @override
  State<UserInbox> createState() => _UserInboxState();
}

class _UserInboxState extends State<UserInbox> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            Center(
              child: CustomText(
                "Inbox",
                color: AppColors.darkBrown,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            Divider(color: AppColors.darkBrown, thickness: 1),

            Expanded(
              child: ListView.separated(itemBuilder: (context, index) {
                return InboxCard();
              }, separatorBuilder: (context, index) {
                return SizedBox(height: 2);
              }, itemCount: 3),
            )

            
          ],
        ),
      ),
    );
  }
}


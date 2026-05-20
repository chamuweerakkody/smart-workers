import 'package:flutter/material.dart';
import 'package:smart_workers/screens/user_screens/user_chat/widgets/chat_bubble.dart';
import 'package:smart_workers/screens/user_screens/user_chat/widgets/message_typing_widget.dart';
import 'package:smart_workers/screens/user_screens/user_chat/widgets/user_chat_header.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class UserChat extends StatefulWidget {
  const UserChat({super.key});

  @override
  State<UserChat> createState() => _UserChatState();
}

class _UserChatState extends State<UserChat> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBrown,
      body: SafeArea(
        child: Column(
          children: [
            UserChatHeader(),
            Divider(color: AppColors.primaryColor, thickness: 1),
            SizedBox(height: 10),

            Expanded(
              child: ListView.separated(
                itemBuilder: (context, index) {
                  return ChatBubble(isSender: index % 2 == 0);
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: 2);
                },
                itemCount: 20,
              ),
            ),

            MessageTypingWidget(),
          ],
        ),
      ),
    );
  }
}


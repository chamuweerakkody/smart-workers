import 'package:chat_bubbles/message_bars/message_bar.dart';
import 'package:flutter/material.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class MessageTypingWidget extends StatelessWidget {
  const MessageTypingWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MessageBar(
      messageBarHintStyle: TextStyle(
        color: AppColors.primaryColor,
      ),
    textFieldTextStyle: TextStyle(
      color: AppColors.primaryColor
    ),
      messageBarColor: AppColors.darkBrown,
      sendButtonColor: AppColors.primaryColor,
      onSend: (text) => print(text),
      actions: [
        InkWell(
          child: Icon(Icons.add, color: AppColors.primaryColor, size: 24),
          onTap: () {},
        ),
        Padding(
          padding: EdgeInsets.only(left: 8, right: 8),
          child: InkWell(
            child: Icon(
              Icons.camera_alt,
              color: AppColors.primaryColor,
              size: 24,
            ),
            onTap: () {},
          ),
        ),
      ],
    );
  }
}

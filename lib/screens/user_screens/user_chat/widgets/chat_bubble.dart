import 'package:chat_bubbles/bubbles/bubble_special_three.dart';
import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({
    required this.text,
    required this.isSender,
    required this.time,
    super.key,
  });

  final String text;
  final bool isSender;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: isSender ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        BubbleSpecialThree(
          text: text,
          color: isSender ? AppColors.primaryColor : AppColors.beige,
          tail: true,
          textStyle: TextStyle(color: isSender ? AppColors.beige : AppColors.primaryColor, fontSize: 16),
          isSender: isSender,
        ),
        Padding(
          padding: EdgeInsets.only(right: 25, left: 25, bottom: 4),
          child: CustomText(
            time,
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: AppColors.beige.withOpacity(0.7),
          ),
        ),
      ],
    );
  }
}

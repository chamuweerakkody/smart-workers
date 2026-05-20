import 'package:chat_bubbles/bubbles/bubble_special_three.dart';
import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({
    this.isSender = true,
    super.key,
  });

  final bool isSender;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: isSender? CrossAxisAlignment.end : CrossAxisAlignment.start ,
      children: [
        BubbleSpecialThree(
          text: 'Hiiiiii',
          color: isSender?AppColors.primaryColor : AppColors.beige,
          tail: false,
          textStyle: TextStyle(color: isSender? AppColors.beige : AppColors.primaryColor, fontSize: 16),
          isSender: isSender,
        ),
    
        Padding(
          padding: EdgeInsets.only(right: 20, left: 20),
          child: CustomText(
            "1 min ago",
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: AppColors.beige,
          ),
        ),
      ],
    );
  }
}

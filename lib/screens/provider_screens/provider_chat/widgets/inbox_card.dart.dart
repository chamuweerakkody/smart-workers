import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/helpers/navigate.dart';
import 'package:smart_workers/screens/user_screens/user_chat/user_chat.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class InboxCard extends StatelessWidget {
  const InboxCard({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigate.navigateTo(context, UserChat());
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10),
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          border: BoxBorder.fromLTRB(
            bottom: BorderSide(color: AppColors.darkBrown),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row( 
              children: [
                Image.asset("assets/icons/profile.png", height: 45, width: 45),
      
                SizedBox(width: 16),
      
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      "John Silva",
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkBrown,
                    ),
      
                    CustomText(
                      "How can I help you?",
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.beige,
                    ),
                  ],
                ),
              ],
            ),
            CustomText(
              "1 min ago",
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppColors.beige,
            ),
          ],
        ),
      ),
    );
  }
}

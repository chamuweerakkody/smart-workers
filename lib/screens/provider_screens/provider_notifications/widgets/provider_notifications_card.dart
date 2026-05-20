import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ProviderNotificationsCard extends StatelessWidget {
  const ProviderNotificationsCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.beige,
        borderRadius: BorderRadius.circular(8)
        ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: AppColors.ash.withOpacity(.3),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Icon(
              Icons.notifications_active_rounded,
              color: AppColors.primaryColor,
            ),
          ),
          SizedBox(width: 13),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                "Booking Confirmed!",
                fontSize: 15,
                color: AppColors.primaryColor,
                fontWeight: FontWeight.bold,
              ),
    
              SizedBox(height: 5),
              CustomText(
                "Your request for a Gardner has been \naccepted by John Silva. He will arrive at \n10.00 AM.",
                color: AppColors.ash,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ],
          ),
          SizedBox(width: 10),
          CustomText(
            "1 min ago",
            color: AppColors.ash,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class WorkRequestCard extends StatelessWidget {
  final VoidCallback onAccept;

  const WorkRequestCard({
    required this.onAccept,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:  EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      padding:  EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
          color: AppColors.beige,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
                color: AppColors.ash,
                offset:  Offset(0, 0),
                blurRadius: 4)
          ]),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    "Garden Care",
                    color: AppColors.darkBrown,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.person,
                        color: AppColors.ash,
                        size: 13,
                      ),
                       SizedBox(height: 5),
                      CustomText(
                        "Chamudi Weerakkody",
                        fontSize: 13,
                        color: AppColors.ash,
                      )
                    ],
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.location_pin,
                        color: AppColors.ash,
                        size: 13,
                      ),
                       SizedBox(height: 5),
                      CustomText(
                        "Moratuwa, Sri Lanka",
                        fontSize: 13,
                        color: AppColors.ash,
                      )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.calendar_today_rounded,
                        color: AppColors.ash,
                        size: 13,
                      ),
                       SizedBox(height: 5),
                      CustomText(
                        "May 10, 2026",
                        fontSize: 13,
                        color: AppColors.ash,
                      )
                    ],
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.access_time_rounded,
                        color: AppColors.ash,
                        size: 13,
                      ),
                       SizedBox(height: 5),
                      CustomText(
                        "10.30 AM - 12.30 PM",
                        fontSize: 13,
                        color: AppColors.ash,
                      )
                    ],
                  )
                ],
              ),
              CustomText(
                "Rs. 10,000",
                color: Colors.green,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              )
            ],
          ),

           SizedBox(height: 15),
          CustomButton(
              containerColor: AppColors.primaryColor,
              color: AppColors.beige,
              text: "Accept Request",
              onTap: onAccept
          )
        ],
      ),
    );
  }
}
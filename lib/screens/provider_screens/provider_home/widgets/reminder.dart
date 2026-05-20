import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';
import 'package:smart_workers/screens/provider_screens/provider_tasks/provider_tasks.dart'; // Verify your task class path import here

class Reminder extends StatelessWidget {
  const Reminder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        TaskManager.selectedCategoryIndexNotifier.value = 0;

        TaskManager.activeTabNotifier.value = 1; 
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.beige,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              // ignore: deprecated_member_use
              color: AppColors.ash.withOpacity(0.2),
              offset:  Offset(0, 0),
              blurRadius: 4,
            )
          ],
        ),
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding:  EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      // ignore: deprecated_member_use
                      color: Colors.red.withOpacity(.2),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child:  Icon(
                      Icons.alarm_on_rounded,
                      color: Colors.red,
                      size: 20,
                    ),
                  ),
                   SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        "upcoming schedule",
                        color: AppColors.ash,
                        fontSize: 13,
                      ),
                      CustomText(
                        "Garden Cleanup @ 10.30 PM",
                        color: AppColors.darkBrown,
                        fontSize: 14,
                      )
                    ],
                  )
                ],
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 15,
                color: AppColors.darkBrown,
              )
            ],
          ),
        ),
      ),
    );
  }
}
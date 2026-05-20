import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ObScreen3 extends StatelessWidget {
  const ObScreen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Image.asset("assets/icons/ratereview.png")),
          SizedBox(height: 30),
          CustomText("Rate, Review & \n Manage Services",
          color:AppColors.yellow,
          fontSize: 30,
          textAlign: TextAlign.center,
          ),
          SizedBox(height: 15),
          CustomText("Share your experiences, rate \nservice providers, and \nmanage bookings easily",
          color: AppColors.darkBrown,
          fontSize: 20,
          textAlign: TextAlign.center,)
        ],
      ),
    );
  }
}
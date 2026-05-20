import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ObScreen1 extends StatelessWidget {
  const ObScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Image.asset("assets/icons/searchwork.png")),
          SizedBox(height: 30),
          CustomText(
            "Find Trusted \nLocal Workers",
            color: AppColors.yellow,
            fontSize: 30,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 15),
          CustomText(
            "Discover verified service \nproviders near you for all your\neveryday needs",
            color: AppColors.darkBrown,
            fontSize: 20,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ObScreen2 extends StatelessWidget {
  const ObScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Image.asset("assets/icons/bookpay.png")),
          SizedBox(height: 30),
          CustomText(
            "Book & Pay \nSecurely",
            color: AppColors.yellow,
            fontSize: 30,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 15),
          CustomText(
            "Book services instantly, \nschedule at your convenience \nand make secure \npayments",
            color: AppColors.darkBrown,
            fontSize: 20,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

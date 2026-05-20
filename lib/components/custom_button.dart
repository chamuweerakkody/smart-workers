import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';


class CustomButton extends StatelessWidget {
  const CustomButton({
    required this.text,
    required this.onTap,
    this.isLoading = false,
    this.containerColor = AppColors.primaryColor,
    this.color = AppColors.yellow,
    super.key,
  });

  final String text;
  final Function() onTap;
  final bool isLoading;
  final Color containerColor;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isLoading? null : onTap,
      child: Container(
        height: 50,
        width:  259,
        alignment: Alignment.center, 
        decoration: BoxDecoration(
          color: containerColor,
          borderRadius: BorderRadius.circular(8),
          border: BoxBorder.all(color: color),
          boxShadow: [
            // ignore: deprecated_member_use
            BoxShadow(color: AppColors.darkBrown.withOpacity(.2),
            offset: Offset(0,0), 
            blurRadius: 10
        )] 
        ),
        child: isLoading?CircularProgressIndicator(
          color: color,
        ) :CustomText(text,
          color: color,
          fontSize: 18,
          fontWeight: FontWeight.w500,
          ),
      ),
    );
  }
}
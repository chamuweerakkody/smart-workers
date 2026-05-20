import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    required this.labelText,
    this.obscureText = false,
    this.controller,
    this.color = AppColors.yellow,
    this.containerColor = AppColors.primaryColor,
    this.icon

  });

  final String hintText;
  final String labelText;
  final bool obscureText;
  final TextEditingController? controller;
  final Color color;
  final Color containerColor;
  final IconData? icon;
  

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: containerColor,
          boxShadow: [
            
            // ignore: deprecated_member_use
            BoxShadow(color: AppColors.darkBrown.withOpacity(.2),
            offset: Offset(0,0),
            blurRadius: 10
            )]
        ),
        child: TextField(
          obscureText: obscureText,
          controller: controller,
          decoration: InputDecoration(
            prefixIcon: Icon(
              icon,
              color: AppColors.primaryColor,
              ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: color,)),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
              color: color,
              ),
            ),
            label: CustomText(labelText,
             color: color,),
            hintText: hintText,
            hintStyle: TextStyle(
              color: color,
            ),
          ),
        ),
      );
  }
}
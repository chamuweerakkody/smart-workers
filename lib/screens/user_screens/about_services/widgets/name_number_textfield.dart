import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class NameNumberTextField extends StatelessWidget {
  const NameNumberTextField({
    required this.icon,
    required this.hintText,
    required this.controller,
    this.keyboardType,
    this.maxLength,
    this.inputFormatters,
    super.key,
  });

  final IconData icon;
  final String hintText;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: AppColors.beige,
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: AppColors.ash.withOpacity(.3),
            offset: const Offset(0, 0),
            blurRadius: 10,
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        cursorColor: AppColors.primaryColor,
        keyboardType: keyboardType,
        maxLength: maxLength,
        inputFormatters: inputFormatters,
        decoration: InputDecoration(
          counterText: "",
          prefixIcon: Icon(
            icon,
            color: AppColors.primaryColor,
          ),
          hintText: hintText,
          hintStyle: TextStyle(
            color: AppColors.primaryColor,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
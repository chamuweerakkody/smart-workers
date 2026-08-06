import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    required this.labelText,
    this.obscureText = false,
    this.controller,
    this.color = AppColors.yellow,
    this.containerColor = AppColors.primaryColor,
    this.icon,
    this.keyboardType,
    this.maxLength,
    this.inputFormatters,
  });

  final String hintText;
  final String labelText;
  final bool obscureText;
  final TextEditingController? controller;
  final Color color;
  final Color containerColor;
  final IconData? icon;
  final TextInputType? keyboardType;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: widget.containerColor,
        boxShadow: [
          // ignore: deprecated_member_use
          BoxShadow(
            color: AppColors.darkBrown.withOpacity(.2),
            offset: const Offset(0, 0),
            blurRadius: 10,
          )
        ],
      ),
      child: TextField(
        style: TextStyle(
          color: widget.color,
        ),
        obscureText: _obscureText,
        controller: widget.controller,
        keyboardType: widget.keyboardType,
        maxLength: widget.maxLength,
        inputFormatters: widget.inputFormatters,
        decoration: InputDecoration(
          counterText: "",
          prefixIcon: widget.icon != null
              ? Icon(
                  widget.icon,
                  color: AppColors.primaryColor,
                )
              : null,
          suffixIcon: widget.obscureText
              ? IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                    color: widget.color,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                )
              : null,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: widget.color),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: widget.color,
            ),
          ),
          label: CustomText(
            widget.labelText,
            color: widget.color,
          ),
          hintText: widget.hintText,
          hintStyle: TextStyle(
            color: widget.color,
          ),
        ),
      ),
    );
  }
}
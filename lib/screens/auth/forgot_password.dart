import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:smart_workers/components/app_logo.dart';
import 'package:smart_workers/components/common_back_button.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/custom_textfield.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/helpers/snack_bar.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _otpInputController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  String? _generatedOtp;
  bool _otpSent = false;
  bool _otpVerified = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _otpInputController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _sendOtp() {
    final phone = _phoneController.text.trim();
    if (phone.isEmpty) {
      SnackBarr.showSnackBar(context, "Please enter your phone number first.", type: AnimatedSnackBarType.warning);
      return;
    }

    if (phone.length != 10 || !RegExp(r'^\d{10}$').hasMatch(phone)) {
      SnackBarr.showSnackBar(context, "Phone number must be exactly 10 digits.", type: AnimatedSnackBarType.warning);
      return;
    }

    // Generate random 4-digit OTP
    final random = Random();
    final otp = (1000 + random.nextInt(9000)).toString();
    
    setState(() {
      _generatedOtp = otp;
      _otpSent = true;
    });

    // Display locally generated OTP in a dialogue box for offline convenience
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.beige,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: CustomText(
            "OTP Sent Locally",
            color: AppColors.primaryColor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                "Because this application operates offline, here is your generated OTP:",
                color: AppColors.ash,
                fontSize: 14,
              ),
              const SizedBox(height: 15),
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: CustomText(
                    otp,
                    color: AppColors.beige,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: CustomText(
                "Copy & Proceed",
                color: AppColors.primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        );
      },
    );
  }

  void _verifyOtp() {
    final enteredOtp = _otpInputController.text.trim();
    if (enteredOtp.isEmpty) {
      SnackBarr.showSnackBar(context, "Please enter the OTP.", type: AnimatedSnackBarType.warning);
      return;
    }

    if (enteredOtp == _generatedOtp) {
      setState(() {
        _otpVerified = true;
      });
      SnackBarr.showSnackBar(context, "OTP Verified successfully!", type: AnimatedSnackBarType.success);
    } else {
      SnackBarr.showSnackBar(context, "Invalid OTP code. Please try again.", type: AnimatedSnackBarType.error);
    }
  }

  void _resetPassword() async {
    final password = _passwordController.text.trim();
    final confirm = _confirmPasswordController.text.trim();

    if (password.isEmpty || confirm.isEmpty) {
      SnackBarr.showSnackBar(context, "Please enter both password fields.", type: AnimatedSnackBarType.warning);
      return;
    }

    if (password != confirm) {
      SnackBarr.showSnackBar(context, "Passwords do not match.", type: AnimatedSnackBarType.warning);
      return;
    }

    final success = await DatabaseHelper.instance.resetPassword(_phoneController.text.trim(), password);
    
    if (!mounted) return;

    if (success) {
      SnackBarr.showSnackBar(context, "Password updated successfully! Please login.", type: AnimatedSnackBarType.success);
      Navigator.pop(context);
    } else {
      SnackBarr.showSnackBar(context, "Phone number is not registered.", type: AnimatedSnackBarType.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: const CommonBackButton(),
                ),
                const SizedBox(height: 30),
                CustomText(
                  "Forgot Password",
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: AppColors.yellow,
                ),
                const SizedBox(height: 30),
                const AppLogo(),
                const SizedBox(height: 50),

                if (!_otpSent) ...[
                  // Step 1: Input Phone Number
                  CustomText(
                    "Please enter your registered phone number. You will receive an offline OTP to reset your password.",
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.beige,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  CustomTextField(
                    controller: _phoneController,
                    hintText: "Enter your phone number here",
                    labelText: "Phone Number",
                    icon: Icons.phone_android_rounded,
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  ),
                  const SizedBox(height: 40),
                  CustomButton(
                    text: "Send OTP",
                    onTap: _sendOtp,
                  ),
                ] else if (_otpSent && !_otpVerified) ...[
                  // Step 2: Verification of local OTP
                  CustomText(
                    "Enter the 4-digit local verification code sent to your phone:",
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.beige,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  CustomTextField(
                    controller: _otpInputController,
                    hintText: "Enter 4-digit code",
                    labelText: "Verification Code",
                    icon: Icons.lock_clock_rounded,
                  ),
                  const SizedBox(height: 40),
                  CustomButton(
                    text: "Verify OTP",
                    onTap: _verifyOtp,
                  ),
                ] else ...[
                  // Step 3: Enter new password
                  CustomText(
                    "OTP verified successfully! Choose your new secure password below:",
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.beige,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  CustomTextField(
                    controller: _passwordController,
                    hintText: "Enter new password",
                    labelText: "New Password",
                    obscureText: true,
                    icon: Icons.lock_outline_rounded,
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    controller: _confirmPasswordController,
                    hintText: "Confirm new password",
                    labelText: "Confirm Password",
                    obscureText: true,
                    icon: Icons.lock_rounded,
                  ),
                  const SizedBox(height: 40),
                  CustomButton(
                    text: "Reset Password",
                    onTap: _resetPassword,
                  ),
                ],
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

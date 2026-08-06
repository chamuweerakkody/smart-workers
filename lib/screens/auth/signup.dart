import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:smart_workers/components/app_logo.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/custom_textfield.dart';
import 'package:smart_workers/helpers/navigate.dart';
import 'package:smart_workers/helpers/snack_bar.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/screens/auth/login.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class Signup extends StatefulWidget {
  const Signup({required this.role, super.key});

  final String role;

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleSignup() async {
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();
    final password = _passwordController.text.trim();

    if (name.isEmpty || phone.isEmpty || password.isEmpty) {
      SnackBarr.showSnackBar(context, "Please fill in all fields.");
      return;
    }

    if (phone.length != 10 || !RegExp(r'^\d{10}$').hasMatch(phone)) {
      SnackBarr.showSnackBar(context, "Phone number must be exactly 10 digits.");
      return;
    }

    try {
      final userMap = {
        'name': name,
        'phone': phone,
        'password': password,
        'role': widget.role,
      };

      await DatabaseHelper.instance.signup(userMap);
      SnackBarr.showSnackBar(
        context,
        "Account created successfully! Please login.",
        type: AnimatedSnackBarType.success,
      );

      Future.delayed(const Duration(milliseconds: 800), () {
        if (!mounted) return;
        Navigate.navigateTo(context, Login(role: widget.role));
      });
    } catch (e) {
      if (e.toString().contains("UNIQUE")) {
        SnackBarr.showSnackBar(context, "An account with this phone number already exists.");
      } else {
        SnackBarr.showSnackBar(context, "Signup failed. Please try again.");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 25),
                CustomText(
                  "SignUp as ${widget.role}",
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: AppColors.yellow,
                ),
                const SizedBox(height: 41),
          
                AppLogo(),
          
                SizedBox(height: 30),
          
                CustomTextField(
                  controller: _nameController,
                  hintText: "Enter your name here",
                  labelText: "Name",
                  icon: Icons.person,
                ),
          
                SizedBox(height: 10),
          
                CustomTextField(
                  controller: _phoneController,
                  hintText: "Enter your phone number here",
                  labelText: "Phone number",
                  icon: Icons.phone,
                  keyboardType: TextInputType.phone,
                  maxLength: 10,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                ),
          
                SizedBox(height: 10),
          
                CustomTextField(
                  controller: _passwordController,
                  hintText: "Enter your password here",
                  labelText: "Password",
                  obscureText: true,
                  icon: Icons.lock,
                ),
          
                SizedBox(height: 12),
          
                InkWell(
                  onTap: () {
                    Navigate.navigateTo(context, Login(role: widget.role));
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(left: 155),
                    child: CustomText(
                      "Already have an account?",
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.yellow,
                    ),
                  ),
                ),
          
                SizedBox(height: 24),
                CustomButton(
                  text: "SignUp", 
                  onTap: _handleSignup,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
    );
  }
}

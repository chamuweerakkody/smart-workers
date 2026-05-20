import 'package:flutter/material.dart';
import 'package:smart_workers/components/app_logo.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/custom_textfield.dart';
import 'package:smart_workers/helpers/navigate.dart';
import 'package:smart_workers/screens/auth/login.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class Signup extends StatefulWidget {
  const Signup({required this.role, super.key});

  final String role;

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText(
                "SignUp as ${widget.role}",
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: AppColors.yellow,
              ),

              SizedBox(height: 41),

              AppLogo(),

              SizedBox(height: 30),

              CustomTextField(
                hintText: "Enter your name here",
                labelText: "Name",
              ),

              SizedBox(height: 7),

              CustomTextField(
                hintText: "Enter your phone number here",
                labelText: "Phone number",
              ),

              SizedBox(height: 7),

              CustomTextField(
                hintText: "Enter your password here",
                labelText: "Password",
                obscureText: true,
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
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkBrown,
                  ),
                ),
              ),

              SizedBox(height: 24),
              CustomButton(text: "SignUp", onTap: () {}),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:smart_workers/components/app_logo.dart';
import 'package:smart_workers/components/common_back_button.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/custom_textfield.dart';
import 'package:smart_workers/helpers/navigate.dart';
import 'package:smart_workers/screens/auth/forgot_password.dart';
import 'package:smart_workers/screens/provider_screens/provider_main_screen.dart';
import 'package:smart_workers/screens/user_screens/user_main_screen.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class Login extends StatefulWidget {
  const Login({required this.role, super.key});

  final String role;

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 40),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: CommonBackButton()),
                SizedBox(height: 90),
              CustomText(
                "Login as ${widget.role}",
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: AppColors.yellow,
              ),
        
              SizedBox(height: 31),
        
              AppLogo(),
        
              SizedBox(height: 90),
        
              
        
              CustomTextField(
                hintText: "Enter your phone number here",
                labelText: "Phone number",
              ),
        
              SizedBox(height: 6),
        
              CustomTextField(
                hintText: "Enter your password here",
                labelText: "Password",
                obscureText: true,
              ),
        
              SizedBox(height: 12),
        
              InkWell(
                onTap: () {
                  Navigate.navigateTo(context, ForgotPassword());
                },
                child: Padding(
                  padding: const EdgeInsets.only(left: 170),
                  child: CustomText(
                    "Forgot your password?",
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkBrown,
                  ),
                ),
              ),
        
              SizedBox(height: 20),
              CustomButton(
                  text: "Login", 
                  onTap: () {
                    widget.role == "Smart User"? 
                    Navigate.navigateTo(context, UserMainScreen()):
                    Navigate.navigateTo(context, ProviderMainScreen());
                  }),
        
            ],
          ),
        ),
      ),
    );
  }
}

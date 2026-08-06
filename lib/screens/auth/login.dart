import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:smart_workers/components/app_logo.dart';
import 'package:smart_workers/components/common_back_button.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/custom_textfield.dart';
import 'package:smart_workers/helpers/navigate.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/helpers/snack_bar.dart';
import 'package:smart_workers/database/database_helper.dart';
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
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    final phone = _phoneController.text.trim();
    final password = _passwordController.text.trim();

    if (phone.isEmpty || password.isEmpty) {
      SnackBarr.showSnackBar(context, "Please fill in all fields.");
      return;
    }

    if (phone.length != 10 || !RegExp(r'^\d{10}$').hasMatch(phone)) {
      SnackBarr.showSnackBar(context, "Phone number must be exactly 10 digits.");
      return;
    }

    final user = await DatabaseHelper.instance.login(phone, password, widget.role);

    if (user != null) {
      SessionManager.setCurrentUser(user);
      SnackBarr.showSnackBar(
        context,
        "Login successful! Welcome ${user['name']}.",
        type: AnimatedSnackBarType.success,
      );

      Future.delayed(const Duration(milliseconds: 800), () {
        if (!mounted) return;
        if (widget.role == "Smart User") {
          Navigate.navigateTo(context, const UserMainScreen());
        } else {
          Navigate.navigateTo(context, const ProviderMainScreen());
        }
      });
    } else {
      SnackBarr.showSnackBar(context, "Invalid phone number or password.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 40),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: CommonBackButton()),
                  SizedBox(height: 50),
                CustomText(
                  "Login as ${widget.role}",
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: AppColors.yellow,
                ),
          
                SizedBox(height: 31),
          
                AppLogo(),
          
                SizedBox(height: 50),
          
                CustomTextField(
                  controller: _phoneController,
                  hintText: "Enter your phone number here",
                  labelText: "Phone number",
                  icon: Icons.phone,
                  keyboardType: TextInputType.phone,
                  maxLength: 10,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                ),
          
                SizedBox(height: 15),
          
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
                    Navigate.navigateTo(context, ForgotPassword());
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(left: 170),
                    child: CustomText(
                      "Forgot your password?",
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.yellow,
                    ),
                  ),
                ),
          
                SizedBox(height: 25),
                CustomButton(
                    text: "Login", 
                    onTap: _handleLogin,
                ),
          
              ],
            ),
          ),
        ),
      ),
    );
  }
}


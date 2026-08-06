import 'package:flutter/material.dart';
import 'package:smart_workers/components/app_logo.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/helpers/navigate.dart';
import 'package:smart_workers/screens/auth/signup.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

import 'package:smart_workers/screens/admin/admin_dashboard.dart';

class RoleSelect extends StatefulWidget {
  const RoleSelect({super.key});

  @override
  State<RoleSelect> createState() => _RoleSelectState();
}

class _RoleSelectState extends State<RoleSelect> {
  final TextEditingController _passcodeController = TextEditingController();

  @override
  void dispose() {
    _passcodeController.dispose();
    super.dispose();
  }

  void _showAdminPasscodeDialog() {
    _passcodeController.clear();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.darkBrown,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: CustomText(
            "Admin Access",
            color: AppColors.yellow,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            textAlign: TextAlign.center,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomText(
                "Enter secret admin passcode to continue",
                color: AppColors.beige,
                fontSize: 14,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _passcodeController,
                obscureText: true,
                keyboardType: TextInputType.number,
                maxLength: 4,
                style: TextStyle(color: AppColors.yellow, fontSize: 20, letterSpacing: 5),
                decoration: InputDecoration(
                  counterText: "",
                  filled: true,
                  fillColor: AppColors.primaryColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: AppColors.yellow),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: AppColors.yellow, width: 2),
                  ),
                  hintText: "••••",
                  hintStyle: TextStyle(color: AppColors.ash, fontSize: 20),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: CustomText("Cancel", color: AppColors.beige, fontWeight: FontWeight.bold),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.yellow,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () {
                if (_passcodeController.text == "8888") {
                  Navigator.pop(context);
                  Navigate.navigateTo(context, const AdminDashboard());
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Incorrect passcode. Access Denied."),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: CustomText("Verify", color: AppColors.darkBrown, fontWeight: FontWeight.bold),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Spacer(),
          Center(
            child: GestureDetector(
              onLongPress: _showAdminPasscodeDialog,
              child: AppLogo(),
            ),
          ),
          const Spacer(),
          Row(
            children: [
              SizedBox(width: 20),
              CustomText("Continue as", color: AppColors.yellow, fontSize: 30),
            ],
          ),
          SizedBox(height: 50),
          RoleButton(
            text: "Smart User",
            onTap: () {
              Navigate.navigateTo(context, Signup(role: "Smart User"));
            },
          ),
          SizedBox(height: 15),
          RoleButton(
            text: "Smart Worker",
            onTap: () {
              Navigate.navigateTo(context, Signup(role: "Smart Worker"));
            },
          ),
          Spacer(),
        ],
      ),
    );
  }
}

class RoleButton extends StatelessWidget {
  const RoleButton({
    required this.text,
    required this.onTap,
    this.isLoading = false,
    super.key,
  });

  final String text;
  final Function() onTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isLoading ? null : onTap,
      child: Row(
        children: [
          SizedBox(width: 20),
          Container(
            height: 60,
            width: 350,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.yellow, width: 2),
              boxShadow: [
                BoxShadow(
                  // ignore: deprecated_member_use
                  color: AppColors.darkBrown.withOpacity(.2),
                  offset: Offset(0, 0),
                  blurRadius: 10,
                ),
              ],
            ),
            child: isLoading
                ? CircularProgressIndicator(color: AppColors.white)
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      CustomText(
                        text,
                        color: AppColors.yellow,
                        fontSize: 25,
                        fontWeight: FontWeight.w500,
                      ),

                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: AppColors.yellow,
                        size: 25,
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

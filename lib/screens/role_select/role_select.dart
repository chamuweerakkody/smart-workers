import 'package:flutter/material.dart';
import 'package:smart_workers/components/app_logo.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/helpers/navigate.dart';
import 'package:smart_workers/screens/auth/signup.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class RoleSelect extends StatefulWidget {
  const RoleSelect({super.key});

  @override
  State<RoleSelect> createState() => _RoleSelectState();
}

class _RoleSelectState extends State<RoleSelect> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Spacer(),
          Center(child: AppLogo()),
          Spacer(),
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

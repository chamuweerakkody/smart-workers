import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/custom_textfield.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/helpers/snack_bar.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/widgets/profile_tile_screen_header.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _idNumberController = TextEditingController();

  bool isEditing = false;

  @override
  void initState() {
    super.initState();
    _nameController.text = SessionManager.userName;
    _emailController.text = SessionManager.userEmail;
    _phoneController.text = SessionManager.userPhone;
    _idNumberController.text = SessionManager.userIdNumber;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _idNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: SingleChildScrollView( 
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ProfileTileScreenHeader(text: "Personal Information"),
              
              const SizedBox(height: 10),

              Container(
                padding: const EdgeInsets.only(top: 20, left: 20, right: 20, bottom: 30),
                margin: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: AppColors.beige,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      isEditing ? "Update your details" : "Your Personal Details",
                      color: AppColors.primaryColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    const Divider(height: 30),

                    // First State (!isEditing): Displays information tiles first
                    if (!isEditing) ...[
                      infoTile(Icons.badge_rounded, "ID", _idNumberController.text),
                      infoTile(Icons.person_rounded, "Full Name", _nameController.text),
                      infoTile(Icons.email_rounded, "Email Address", _emailController.text),
                      infoTile(Icons.phone_iphone_rounded, "Phone Number", _phoneController.text),
                    ] 
                    // Second State (isEditing): Displays the input form fields
                    else ...[
                      CustomTextField(
                        controller: _nameController,
                        hintText: "Full Name",
                        labelText: "Full Name",
                        color: AppColors.primaryColor,
                        containerColor: AppColors.beige,
                        icon: Icons.person_outline_rounded,
                      ),
                      const SizedBox(height: 15),
                      CustomTextField(
                        controller: _emailController,
                        hintText: "Email Address",
                        labelText: "Email Address",
                        color: AppColors.primaryColor,
                        containerColor: AppColors.beige,
                        icon: Icons.mail_outline_rounded,
                      ),
                      const SizedBox(height: 15),
                      CustomTextField(
                        controller: _phoneController,
                        hintText: "Phone Number",
                        labelText: "Phone Number",
                        color: AppColors.primaryColor,
                        containerColor: AppColors.beige,
                        icon: Icons.phone_android_rounded,
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      ),
                      const SizedBox(height: 15),
                      CustomTextField(
                        controller: _idNumberController,
                        hintText: "ID Number",
                        labelText: "ID Number",
                        color: AppColors.primaryColor,
                        containerColor: AppColors.beige,
                        icon: Icons.badge_outlined,
                      ),
                    ],

                    const SizedBox(height: 40),

                    Center(
                      child: CustomButton(
                        text: isEditing ? "Update Your Profile" : "Edit Your Profile",
                        onTap: () async {
                          if (isEditing) {
                            final name = _nameController.text.trim();
                            final email = _emailController.text.trim();
                            final phone = _phoneController.text.trim();
                            final idNumber = _idNumberController.text.trim();

                            if (name.isEmpty || phone.isEmpty) {
                              SnackBarr.showSnackBar(
                                context,
                                "Name and phone number cannot be empty.",
                                type: AnimatedSnackBarType.warning,
                              );
                              return;
                            }

                            if (phone.length != 10 || !RegExp(r'^\d{10}$').hasMatch(phone)) {
                              SnackBarr.showSnackBar(
                                context,
                                "Phone number must be exactly 10 digits.",
                                type: AnimatedSnackBarType.warning,
                              );
                              return;
                            }

                            // Save to SQLite
                            await DatabaseHelper.instance.updateUserPersonalInfo(
                              userId: SessionManager.userId,
                              name: name,
                              email: email,
                              phone: phone,
                              idNumber: idNumber,
                            );

                            // Update in-memory session manager
                            SessionManager.updatePersonalInfo(
                              name: name,
                              email: email,
                              phone: phone,
                              idNumber: idNumber,
                            );

                             if (!mounted) return;
                            SnackBarr.showSnackBar(
                              context,
                              "Profile updated successfully!",
                              type: AnimatedSnackBarType.success,
                            );
                          }
                          setState(() {
                            isEditing = !isEditing; 
                          });
                        },
                        color: AppColors.beige,
                        containerColor: AppColors.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget infoTile(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primaryColor, size: 20),
          ),
          const SizedBox(width: 15),
          Expanded( // Added Expanded to safely stop UI overflows if user names/emails get long
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(label, fontSize: 12, color: AppColors.ash),
                CustomText(
                  value.isEmpty ? "Not Provided" : value, 
                  fontSize: 15, 
                  fontWeight: FontWeight.bold, 
                  color: AppColors.primaryColor
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
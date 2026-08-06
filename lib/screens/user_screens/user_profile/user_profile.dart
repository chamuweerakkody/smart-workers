import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:sqflite/sqflite.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/avatar_widget.dart';
import 'package:smart_workers/helpers/navigate.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/helpers/snack_bar.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/screens/role_select/role_select.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/about_us_screen.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/help_center_screen.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/payment_methods_screen.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/personal_info_screen.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/saved_addresses_screen.dart';
import 'package:smart_workers/screens/user_screens/user_profile/widgets/profile_tile.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class UserProfile extends StatefulWidget {
  const UserProfile({super.key});

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  void _pickProfileImage() async {
    try {
      final picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 500,
        maxHeight: 500,
        imageQuality: 85,
      );
      if (image != null) {
        final dbPath = await getDatabasesPath();
        final fileName = 'profile_user_${SessionManager.userId}_${DateTime.now().millisecondsSinceEpoch}.jpg';
        final persistentPath = '$dbPath/$fileName';
        await File(image.path).copy(persistentPath);

        await DatabaseHelper.instance.updateUserProfilePicture(SessionManager.userId, persistentPath);
        SessionManager.updateProfilePicture(persistentPath);
        if (!mounted) return;
        setState(() {});
        SnackBarr.showSnackBar(context, "Profile picture updated successfully!", type: AnimatedSnackBarType.success);
      }
    } catch (e) {
      if (!mounted) return;
      SnackBarr.showSnackBar(context, "Failed to select picture from gallery.", type: AnimatedSnackBarType.warning);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 30),
              GestureDetector(
                onTap: _pickProfileImage,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.darkBrown),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: AvatarWidget(
                    avatarType: SessionManager.userProfilePicture,
                    size: 70,
                    iconSize: 40,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              CustomText(
                SessionManager.userName,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),

              const SizedBox(height: 50),

              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                padding: const EdgeInsets.symmetric(vertical: 40),
                decoration: BoxDecoration(
                  color: AppColors.beige,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    ProfileTile(
                      onTap: (){
                        Navigate.navigateTo(context, const PersonalInfoScreen());
                      },
                      leadingIcon: Icons.person_outline_rounded,
                      tileText: "Personal Information",
                    ),
                    ProfileTile(
                      onTap: (){
                        Navigate.navigateTo(context, const SavedAddressesScreen());
                      },
                      leadingIcon: Icons.location_on_outlined,
                      tileText: "Saved Addresses",
                    ),
                    ProfileTile(
                      onTap: () {
                        Navigate.navigateTo(context, const PaymentMethodsScreen());
                      },
                      leadingIcon: Icons.payment_rounded,
                      tileText: "Payment Methods",
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Divider(
                        color: AppColors.primaryColor,
                        thickness: 1,
                      ),
                    ),

                    ProfileTile(
                      onTap: (){
                        Navigate.navigateTo(context, const HelpCenterScreen());
                      },
                      leadingIcon: Icons.help_outline_rounded,
                      tileText: "Help center",
                    ),
                    ProfileTile(
                      onTap: () {
                        Navigate.navigateTo(context, const AboutUsScreen());
                      },
                      leadingIcon: Icons.info_outline_rounded,
                      tileText: "About us",
                    ),
                     ProfileTile(
                      onTap: () {
                        SessionManager.logout();
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => const RoleSelect()),
                          (route) => false,
                        );
                      },
                      leadingIcon: Icons.logout_rounded,
                      iconColor: Colors.red,
                      tileText: "Log out",
                      tileTextColor: Colors.red,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

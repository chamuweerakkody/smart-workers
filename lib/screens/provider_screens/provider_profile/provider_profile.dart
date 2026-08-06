import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:sqflite/sqflite.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/helpers/navigate.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/helpers/snack_bar.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/screens/role_select/role_select.dart';
import 'package:smart_workers/screens/provider_screens/provider_profile/provider_profile_tile_screens/business_details_screen.dart';
import 'package:smart_workers/screens/provider_screens/provider_profile/provider_profile_tile_screens/my_reviews_ratings_screen.dart';
import 'package:smart_workers/screens/provider_screens/provider_profile/provider_profile_tile_screens/payout_settings_screen.dart';
import 'package:smart_workers/screens/provider_screens/provider_profile/provider_profile_tile_screens/provider_help_center_screen.dart';
import 'package:smart_workers/screens/provider_screens/provider_profile/widgets/provider_profile_tile.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ProviderProfile extends StatefulWidget {
  const ProviderProfile({super.key});

  @override
  State<ProviderProfile> createState() => _ProviderProfileState();
}

class _ProviderProfileState extends State<ProviderProfile> {
  void _handleLogout() {
    SessionManager.logout();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const RoleSelect()),
      (route) => false,
    );
  }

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
        final fileName = 'profile_worker_${SessionManager.userId}_${DateTime.now().millisecondsSinceEpoch}.jpg';
        final persistentPath = '$dbPath/$fileName';
        await File(image.path).copy(persistentPath);

        await DatabaseHelper.instance.updateUserProfilePicture(SessionManager.userId, persistentPath);
        SessionManager.updateProfilePicture(persistentPath);
        if (mounted) {
          setState(() {});
          SnackBarr.showSnackBar(context, "Profile picture updated successfully!", type: AnimatedSnackBarType.success);
        }
      }
    } catch (e) {
      SnackBarr.showSnackBar(context, "Failed to select picture from emulator gallery.", type: AnimatedSnackBarType.warning);
    }
  }

  Widget _buildProfileImage() {
    final path = SessionManager.userProfilePicture;
    if (path == 'default' || path.isEmpty) {
      return Image.asset(
        "assets/icons/profile.png",
        width: 70,
        height: 70,
      );
    }

    final file = File(path);
    if (file.existsSync()) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: Image.file(
          file,
          width: 70,
          height: 70,
          fit: BoxFit.cover,
        ),
      );
    }

    return Image.asset(
      "assets/icons/profile.png",
      width: 70,
      height: 70,
    );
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
                  child: _buildProfileImage(),
                ),
              ),

              const SizedBox(height: 10),

              CustomText(
                SessionManager.userName,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),

              const SizedBox(height: 40),

              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                padding: const EdgeInsets.symmetric(vertical: 30),
                decoration: BoxDecoration(
                  color: AppColors.beige,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    ProviderProfileTile(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const BusinessDetailsScreen()),
                        );
                      },
                      leadingIcon: Icons.person_outline_rounded,
                      tileText: "Business Details",
                    ),
                    
                    ProviderProfileTile(
                      onTap: () {
                        Navigate.navigateTo(context, const PayoutSettingsScreen());
                      },
                      leadingIcon: Icons.payment_rounded,
                      tileText: "Payout Settings",
                    ),

                    ProviderProfileTile(
                      onTap: () {
                        Navigate.navigateTo(context, const MyReviewsRatingsScreen());
                      },
                      leadingIcon: Icons.reviews_rounded,
                      tileText: "My Reviews and Ratings",
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Divider(
                        color: AppColors.primaryColor,
                        thickness: 1,
                      ),
                    ),

                    ProviderProfileTile(
                      onTap: () {
                        Navigate.navigateTo(context, const ProviderHelpCenterScreen());
                      },
                      leadingIcon: Icons.help_outline_rounded,
                      tileText: "Help center",
                    ),
                    
                    ProviderProfileTile(
                      onTap: _handleLogout,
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
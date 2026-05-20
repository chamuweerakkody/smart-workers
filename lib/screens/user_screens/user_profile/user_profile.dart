import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/helpers/navigate.dart';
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 30),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.darkBrown),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Image.asset(
                  "assets/icons/profile.png",
                  width: 70,
                  height: 70,
                ),
              ),
              SizedBox(height: 10),
              CustomText(
                "Chamudi Weerakkody",
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),

              SizedBox(height: 50),

              Container(
                margin: EdgeInsets.symmetric(horizontal: 10),
                padding: EdgeInsets.symmetric(vertical: 40),
                decoration: BoxDecoration(
                  color: AppColors.beige,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    ProfileTile(
                      onTap: (){
                        Navigate.navigateTo(context, PersonalInfoScreen());
                      },
                      leadingIcon: Icons.person_outline_rounded,
                      tileText: "Personal Information",
                    ),
                    ProfileTile(
                      onTap: (){
                        Navigate.navigateTo(context, SavedAddressesScreen());
                      },
                      leadingIcon: Icons.location_on_outlined,
                      tileText: "Saved Addresses",
                    ),
                    ProfileTile(
                      onTap: () {
                        Navigate.navigateTo(context, PaymentMethodsScreen());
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
                        Navigate.navigateTo(context, HelpCenterScreen());
                      },
                      leadingIcon: Icons.help_outline_rounded,
                      tileText: "Help center",
                    ),
                    ProfileTile(
                      onTap: () {
                        Navigate.navigateTo(context, AboutUsScreen());
                      },
                      leadingIcon: Icons.info_outline_rounded,
                      tileText: "About us",
                    ),
                    ProfileTile(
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

import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/helpers/navigate.dart';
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
                    "John Silva",
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkBrown,
                  ),

                  CustomText(
                    "Professional Gardener",
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.ash,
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
                    ProviderProfileTile(
                      onTap: (){
                        Navigate.navigateTo(context, BusinessDetailsScreen());
                      },
                      leadingIcon: Icons.person_outline_rounded,
                      tileText: "Business Details",
                    ),
                    
                    ProviderProfileTile(
                      onTap: () {
                        Navigate.navigateTo(context, PayoutSettingsScreen());
                      },
                      leadingIcon: Icons.payment_rounded,
                      tileText: "Payout Settings",
                    ),

                    ProviderProfileTile(
                      onTap: () {
                        Navigate.navigateTo(context, MyReviewsRatingsScreen());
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
                      onTap: (){
                        Navigate.navigateTo(context, ProviderHelpCenterScreen());
                      },
                      leadingIcon: Icons.help_outline_rounded,
                      tileText: "Help center",
                    ),
                    
                    ProviderProfileTile(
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
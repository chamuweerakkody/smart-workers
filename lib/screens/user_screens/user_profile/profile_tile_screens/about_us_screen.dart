import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/widgets/profile_tile_screen_header.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            ProfileTileScreenHeader(text: "About Us"),
            Container(
              padding: EdgeInsets.only(left: 10, right: 10, top: 40,bottom: 250),
              margin: EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: AppColors.beige,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/icons/logobb.png",
                    height: 100,
                    width: 200,
                  ),
                  SizedBox(height: 10),
                  CustomText(
                    "Smart Workers",
                    fontSize: 20,
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(height: 8),

                  CustomText(
                    "Version 1.0.0",
                    fontSize: 13,
                    color: AppColors.ash,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(height: 15),

                  CustomText(
                    "Our Mission",
                    color: AppColors.primaryColor,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(height: 5),
                  CustomText(
                    "At Smart Workers, we believe that maintaining a beautiful home shouldn't be a struggle. Our platform connects you with a diverse team of trusted professionals—from meticulous cleaners and expert gardeners to skilled technicians. We provide a seamless, secure, and transparent experience, ensuring your home is always in the best hands.",
                    color: AppColors.primaryColor,
                    fontSize: 14,
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: 15),
                  CustomText(
                    "Why Choose Us?",
                    color: AppColors.primaryColor,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),

                  SizedBox(height: 5),

                  BulletPoint(point: "Verified Professionals"),
                  BulletPoint(point: "Secure Payments"),
                  BulletPoint(point: "24/7 Support"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BulletPoint extends StatelessWidget {
  const BulletPoint({required this.point, super.key});

  final String point;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.check_circle_rounded, color: Colors.green, size: 20),
          SizedBox(width: 10),
      
          CustomText(point, color: AppColors.primaryColor, fontSize: 14),
        ],
      ),
    );
  }
}

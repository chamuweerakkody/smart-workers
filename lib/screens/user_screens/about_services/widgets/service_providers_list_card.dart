import 'dart:io';
import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/helpers/navigate.dart';
import 'package:smart_workers/screens/user_screens/about_services/provider_details.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ServiceProvidersListCard extends StatelessWidget {
  const ServiceProvidersListCard({
    required this.provider,
    super.key,
  });

  final Map<String, dynamic> provider;

  @override
  Widget build(BuildContext context) {
    final name = provider['name'] ?? 'John Silva';
    final experience = provider['experience'] ?? '5 Years Experience';
    final location = provider['location'] ?? 'Moratuwa, Sri Lanka';
    final rating = provider['rating'] ?? 0.0;
    final reviewsCount = provider['reviews_count'] ?? 0;

    return InkWell(
      onTap: () {
        Navigate.navigateTo(context, ProviderDetails(provider: provider));
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
            color: AppColors.beige,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                  color: AppColors.ash, offset: const Offset(0, 0), blurRadius: 4)
            ]),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  height: 70,
                  width: 70,
                  decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(8)),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: (() {
                      final path = provider['profile_picture'];
                      if (path != null && path != 'default' && path.toString().isNotEmpty) {
                        final file = File(path.toString());
                        if (file.existsSync()) {
                          return Image.file(
                            file,
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                          );
                        }
                      }
                      return Padding(
                        padding: const EdgeInsets.all(10),
                        child: Image.asset(
                          "assets/icons/profile.png",
                          width: 35,
                          height: 35,
                          color: AppColors.darkBrown,
                        ),
                      );
                    })(),
                  ),
                ),
                const SizedBox(width: 13),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CustomText(
                          name,
                          fontSize: 16,
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                        if (provider['is_verified'] == 1) ...[
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.verified_rounded,
                            color: Colors.green,
                            size: 16,
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    CustomText(
                      experience,
                      fontSize: 14,
                      color: AppColors.ash,
                      fontWeight: FontWeight.bold,
                    ),
                    const SizedBox(height: 2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 15,
                          color: AppColors.ash,
                        ),
                        const SizedBox(width: 2),
                        CustomText(
                          location,
                          fontSize: 13,
                          color: AppColors.ash,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.star_rate_rounded,
                          color: AppColors.yellow,
                          size: 18, 
                        ),
                        CustomText(
                          rating.toString(),
                          color: AppColors.darkBrown,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        const SizedBox(width: 10),
                        CustomText(
                          "($reviewsCount reviews)",
                          color: AppColors.ash,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        )
                      ],
                    )
                  ],
                ),
              ],
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: AppColors.primaryColor,
              size: 20,
            )
          ],
        ),
      ),
    );
  }
}
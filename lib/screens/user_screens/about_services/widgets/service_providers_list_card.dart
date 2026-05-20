import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/helpers/navigate.dart';
import 'package:smart_workers/screens/user_screens/about_services/provider_details.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ServiceProvidersListCard extends StatelessWidget {
  const ServiceProvidersListCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigate.navigateTo(context, ProviderDetails());
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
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
                  padding: const EdgeInsets.all(10),
                  height: 70,
                  width: 70,
                  decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(8)),
                  child: Image.asset(
                    "assets/icons/profile.png",
                    width: 35,
                    height: 35,
                    color: AppColors.darkBrown,
                  ),
                ),
                const SizedBox(width: 13),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      "John Silva",
                      fontSize: 16,
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                    const SizedBox(height: 2),
                    CustomText(
                      "5 Years Experience ",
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
                          // ignore: deprecated_member_use
                          color: AppColors.ash,
                        ),
                        const SizedBox(width: 2),
                        CustomText(
                          "Moratuwa, Sri Lanka",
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
                          "4.8",
                          color: AppColors.darkBrown,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        const SizedBox(width: 10),
                        CustomText(
                          "(200 reviews)",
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
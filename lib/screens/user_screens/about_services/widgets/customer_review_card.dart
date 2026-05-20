import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/helpers/rating_bar.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class CustomerReviewCard extends StatelessWidget {
  const CustomerReviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.symmetric(
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: AppColors.beige,
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color:
                          AppColors.primaryColor,
                      borderRadius:
                          BorderRadius.circular(
                        100,
                      ),
                    ),
                    child: Image.asset(
                      "assets/icons/profile.png",
                      height: 30,
                      width: 30,
                      color: AppColors.darkBrown,
                    ),
                  ),

                  const SizedBox(width: 10),

                  CustomText(
                    "Chamudi Weerakkody",
                    color: AppColors.primaryColor,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),

              CustomText(
                "2 days ago",
                fontSize: 12,
                color: AppColors.ash,
                fontWeight: FontWeight.bold,
              ),
            ],
          ),

          const SizedBox(height: 5),

          CommonRatingBar(
            initialRating: 4.8,
            itemSize: 15,
            onRatingUpdate: (rating) {
              Logger().i(rating);
            },
          ),

          const SizedBox(height: 5),

          CustomText(
            "John did an amazing job with my backyard. Very professional and tidy.",
            color: AppColors.primaryColor,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ],
      ),
    );
  }
}
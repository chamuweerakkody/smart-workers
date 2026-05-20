import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/helpers/rating_bar.dart';
import 'package:smart_workers/screens/user_screens/about_services/widgets/rating_bar.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/widgets/profile_tile_screen_header.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class MyReviewsRatingsScreen extends StatefulWidget {
  const MyReviewsRatingsScreen({super.key});

  @override
  State<MyReviewsRatingsScreen> createState() => _MyReviewsRatingsScreenState();
}

class _MyReviewsRatingsScreenState extends State<MyReviewsRatingsScreen> {
  
  final int reviewCount = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProfileTileScreenHeader(text: "Reviews & Ratings"),
                RatingsCard(),
                SizedBox(height: 10),
                
                // Uses string interpolation to dynamically show the number
                CustomText(
                  "Customer Feedback ($reviewCount)",
                  color: AppColors.beige,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 10),

                Expanded(
                  child: ListView.separated(
                    itemBuilder: (context, index) {
                      return ReviewCard();
                    }, 
                    separatorBuilder: (context, index) {
                      return SizedBox(height: 5);
                    }, 
                    itemCount: reviewCount, // Linked directly to the variable above
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ReviewCard extends StatelessWidget {
  const ReviewCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      margin: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.beige,
        borderRadius: BorderRadius.circular(8)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                "Chamudi Weerakkody",
                color: AppColors.primaryColor,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
  
              CustomText(
                "May 10, 2026",
                color: AppColors.ash,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              )
            ],
          ),
      
          SizedBox(height: 5),
      
          CommonRatingBar(
            initialRating: 4,
            itemSize: 15,
            onRatingUpdate: (rating) {
              Logger().i(rating);
            },
          ),
      
          SizedBox(height: 5),
      
          CustomText(
            "Quickly replaced the bathroom tap. Fair pricing and friendly attitude.",
            color: AppColors.primaryColor,
            fontSize: 12,
          )
        ],
      ),
    );
  }
}

class RatingsCard extends StatelessWidget {
  const RatingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.beige,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                "Overall Rating",
                color: AppColors.ash,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),

              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                mainAxisAlignment: MainAxisAlignment.start,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  CustomText(
                    "4.8",
                    color: AppColors.darkBrown,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                  CustomText(
                    "/5",
                    color: AppColors.ash,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
              CommonRatingBar(
                initialRating: 4.8,
                itemSize: 15,
                onRatingUpdate: (rating) {
                  Logger().i(rating);
                },
              ),

              CustomText(
                "Based On 2 reviews",
                color: AppColors.ash,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ],
          ),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              children: [
                RatingBar(label: "5", rating: 0.9),

                SizedBox(height: 4),

                RatingBar(label: "4", rating: 0.6),

                SizedBox(height: 4),

                RatingBar(label: "3", rating: 0.4),

                SizedBox(height: 4),

                RatingBar(label: "2", rating: 0.2),

                SizedBox(height: 4),

                RatingBar(label: "1", rating: 0.1),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/helpers/rating_bar.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/screens/user_screens/about_services/widgets/rating_bar.dart' as spec;
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/widgets/profile_tile_screen_header.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class MyReviewsRatingsScreen extends StatefulWidget {
  const MyReviewsRatingsScreen({super.key});

  @override
  State<MyReviewsRatingsScreen> createState() => _MyReviewsRatingsScreenState();
}

class _MyReviewsRatingsScreenState extends State<MyReviewsRatingsScreen> {
  List<Map<String, dynamic>> _reviews = [];
  bool _isLoading = true;
  double _overallRating = 0.0;
  
  // Star ratios
  double _fiveStarRatio = 0.0;
  double _fourStarRatio = 0.0;
  double _threeStarRatio = 0.0;
  double _twoStarRatio = 0.0;
  double _oneStarRatio = 0.0;

  @override
  void initState() {
    super.initState();
    _loadReviews();
  }

  void _loadReviews() async {
    final list = await DatabaseHelper.instance.getReviewsForWorker(SessionManager.userId);
    
    double ratingSum = 0.0;
    int count5 = 0, count4 = 0, count3 = 0, count2 = 0, count1 = 0;

    for (var r in list) {
      final rate = (r['rating'] as num).toDouble();
      ratingSum += rate;
      if (rate >= 4.5) count5++;
      else if (rate >= 3.5) count4++;
      else if (rate >= 2.5) count3++;
      else if (rate >= 1.5) count2++;
      else count1++;
    }

    final total = list.length;
    double avg = total > 0 ? ratingSum / total : 0.0;

    if (!mounted) return;
    setState(() {
      _reviews = list;
      _overallRating = avg;
      if (total > 0) {
        _fiveStarRatio = count5 / total;
        _fourStarRatio = count4 / total;
        _threeStarRatio = count3 / total;
        _twoStarRatio = count2 / total;
        _oneStarRatio = count1 / total;
      }
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ProfileTileScreenHeader(text: "Reviews & Ratings"),
                    
                    // Dynamic Ratings Header
                    Container(
                      padding: const EdgeInsets.all(20),
                      margin: const EdgeInsets.symmetric(vertical: 10),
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
                                    _overallRating.toStringAsFixed(1),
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
                                initialRating: _overallRating,
                                itemSize: 15,
                                onRatingUpdate: (_) {},
                              ),
                              const SizedBox(height: 5),
                              CustomText(
                                "Based on ${_reviews.length} reviews",
                                color: AppColors.ash,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ],
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              children: [
                                spec.RatingBar(label: "5", rating: _fiveStarRatio),
                                const SizedBox(height: 4),
                                spec.RatingBar(label: "4", rating: _fourStarRatio),
                                const SizedBox(height: 4),
                                spec.RatingBar(label: "3", rating: _threeStarRatio),
                                const SizedBox(height: 4),
                                spec.RatingBar(label: "2", rating: _twoStarRatio),
                                const SizedBox(height: 4),
                                spec.RatingBar(label: "1", rating: _oneStarRatio),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    
                    CustomText(
                      "Customer Feedback (${_reviews.length})",
                      color: AppColors.beige,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    const SizedBox(height: 10),

                    Expanded(
                      child: _reviews.isEmpty
                          ? Center(
                              child: CustomText(
                                "No ratings or reviews yet.",
                                color: AppColors.beige.withOpacity(0.5),
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          : ListView.separated(
                              itemBuilder: (context, index) {
                                final review = _reviews[index];
                                return ReviewCard(review: review);
                              }, 
                              separatorBuilder: (context, index) {
                                return const SizedBox(height: 5);
                              }, 
                              itemCount: _reviews.length,
                            ),
                    )
                  ],
                ),
              ),
      ),
    );
  }
}

class ReviewCard extends StatelessWidget {
  final Map<String, dynamic> review;
  const ReviewCard({
    required this.review,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final rating = (review['rating'] as num).toDouble();
    final dateStr = DateFormat('dd MMM yyyy').format(
      DateTime.fromMillisecondsSinceEpoch(review['timestamp'] ?? DateTime.now().millisecondsSinceEpoch),
    );

    return Container(
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.symmetric(vertical: 4),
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
                review['customer_name'] ?? 'Chamudi Weerakkody',
                color: AppColors.primaryColor,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
              CustomText(
                dateStr,
                color: AppColors.ash,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              )
            ],
          ),
      
          const SizedBox(height: 5),
      
          CommonRatingBar(
            initialRating: rating,
            itemSize: 15,
            onRatingUpdate: (_) {},
          ),
      
          const SizedBox(height: 5),
      
          CustomText(
            review['review_text'] ?? '',
            color: AppColors.primaryColor,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          )
        ],
      ),
    );
  }
}
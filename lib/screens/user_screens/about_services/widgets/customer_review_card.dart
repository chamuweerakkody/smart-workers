import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/avatar_widget.dart';
import 'package:smart_workers/helpers/rating_bar.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class CustomerReviewCard extends StatelessWidget {
  final Map<String, dynamic> review;

  const CustomerReviewCard({
    required this.review,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final name = review['customer_name'] ?? 'Chamudi Weerakkody';
    final text = review['review_text'] ?? '';
    final rating = (review['rating'] as num?)?.toDouble() ?? 0.0;
    
    final ts = review['timestamp'] ?? DateTime.now().millisecondsSinceEpoch;
    final dateStr = DateFormat('dd MMM yyyy').format(DateTime.fromMillisecondsSinceEpoch(ts));

    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.beige,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  AvatarWidget(
                    avatarType: review['customer_profile_picture'] ?? 'default',
                    size: 30,
                    iconSize: 18,
                  ),
                  const SizedBox(width: 10),
                  CustomText(
                    name,
                    color: AppColors.primaryColor,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
              CustomText(
                dateStr,
                fontSize: 11,
                color: AppColors.ash,
                fontWeight: FontWeight.bold,
              ),
            ],
          ),
          const SizedBox(height: 5),
          CommonRatingBar(
            initialRating: rating,
            itemSize: 14,
            onRatingUpdate: (_) {},
          ),
          const SizedBox(height: 5),
          CustomText(
            text,
            color: AppColors.primaryColor,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ],
      ),
    );
  }
}
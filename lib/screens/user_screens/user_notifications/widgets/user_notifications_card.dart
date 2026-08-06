import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class UserNotificationsCard extends StatelessWidget {
  const UserNotificationsCard({
    required this.notification,
    super.key,
  });

  final Map<String, dynamic> notification;

  String _formatTimestamp(int timestamp) {
    final date = DateTime.fromMillisecondsSinceEpoch(timestamp);
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inMinutes < 1) {
      return "Just now";
    } else if (diff.inMinutes < 60) {
      return "${diff.inMinutes}m ago";
    } else if (diff.inHours < 24) {
      return "${diff.inHours}h ago";
    } else {
      return DateFormat('dd MMM').format(date);
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = notification['title'] ?? 'Notification';
    final content = notification['content'] ?? '';
    final ts = notification['timestamp'] ?? DateTime.now().millisecondsSinceEpoch;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.beige,
        borderRadius: BorderRadius.circular(8)
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.ash.withOpacity(.3),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Icon(
              Icons.notifications_active_rounded,
              color: AppColors.primaryColor,
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  title,
                  fontSize: 15,
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 5),
                CustomText(
                  content,
                  color: AppColors.ash,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          CustomText(
            _formatTimestamp(ts),
            color: AppColors.ash,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ],
      ),
    );
  }
}
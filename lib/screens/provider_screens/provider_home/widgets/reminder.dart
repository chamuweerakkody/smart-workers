import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';
import 'package:smart_workers/screens/provider_screens/provider_tasks/provider_tasks.dart';

class Reminder extends StatelessWidget {
  final Map<String, dynamic> booking;

  const Reminder({
    required this.booking,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final service = booking['service_name'] ?? booking['job'] ?? 'Garden Cleanup';
    final time = booking['booking_time'] ?? booking['time'] ?? '10.30 AM';
    final date = booking['booking_date'] ?? booking['date'] ?? 'May 10';

    return InkWell(
      onTap: () {
        // Navigate directly to the Tasks board tab
        TaskManager.selectedCategoryIndexNotifier.value = 0; // Select "Upcoming"
        TaskManager.activeTabNotifier.value = 1; // Switch to Tasks tab
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: AppColors.beige,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              // ignore: deprecated_member_use
              color: AppColors.ash.withOpacity(0.2),
              offset: const Offset(0, 0),
              blurRadius: 4,
            )
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(.2),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: const Icon(
                        Icons.alarm_on_rounded,
                        color: Colors.red,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            "upcoming schedule",
                            color: AppColors.ash,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                          CustomText(
                            "$service on $date @ $time",
                            color: AppColors.darkBrown,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 15,
                color: AppColors.darkBrown,
              )
            ],
          ),
        ),
      ),
    );
  }
}
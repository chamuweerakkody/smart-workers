import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/helpers/navigate.dart';
import 'package:smart_workers/helpers/snack_bar.dart';
import 'package:smart_workers/screens/provider_screens/provider_home/widgets/reminder.dart';
import 'package:smart_workers/screens/provider_screens/provider_home/widgets/work_request_card.dart';
import 'package:smart_workers/screens/provider_screens/provider_notifications/provider_notifications.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';
import 'package:smart_workers/screens/provider_screens/provider_tasks/provider_tasks.dart'; 

class ProviderHome extends StatefulWidget {
  const ProviderHome({super.key});

  @override
  State<ProviderHome> createState() => _ProviderHomeState();
}

class _ProviderHomeState extends State<ProviderHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 7),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    "Hello, John!",
                    color: AppColors.darkBrown,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),

                  InkWell(
                    onTap: () {
                      Navigate.navigateTo(context,  ProviderNotifications());
                    },
                    child: Icon(
                      Icons.notifications_rounded,
                      size: 32,
                      color: AppColors.darkBrown,
                    ),
                  ),
                ],
              ),
               SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    margin:  EdgeInsets.only(left: 20),
                    padding:  EdgeInsets.only(
                      top: 8,
                      bottom: 8,
                      left: 8,
                      right: 14,
                    ),
                    decoration: BoxDecoration(
                      // ignore: deprecated_member_use
                      color: AppColors.beige.withOpacity(.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         Icon(
                          Icons.savings_rounded,
                          color: Colors.green,
                          size: 30,
                        ),
                         SizedBox(height: 5),
                        CustomText(
                          "Rs.10,000",
                          color: AppColors.primaryColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                         SizedBox(height: 5),
                        CustomText(
                          "Today's Earnings",
                          color: AppColors.ash,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin:  EdgeInsets.only(right: 20),
                    padding:  EdgeInsets.only(
                      top: 8,
                      bottom: 8,
                      left: 8,
                      right: 14,
                    ),
                    decoration: BoxDecoration(
                      // ignore: deprecated_member_use
                      color: AppColors.beige.withOpacity(.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                             Icon(
                              Icons.check_circle_outline_rounded,
                              color: Colors.orange,
                              size: 30,
                            ),
                             SizedBox(height: 5),
                            CustomText(
                              "12",
                              color: AppColors.primaryColor,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                             SizedBox(height: 5),
                            CustomText(
                              "Jobs Done",
                              color: AppColors.ash,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ],
                        ),
                         SizedBox(width: 60),
                      ],
                    ),
                  ),
                ],
              ),

               SizedBox(height: 25),

              Expanded(
                child: Container(
                  padding:  EdgeInsets.symmetric(horizontal: 10, vertical: 25),
                  decoration:  BoxDecoration(
                    color: AppColors.beige,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Reminder(),
                       SizedBox(height: 25),
                      CustomText(
                        "New Opportunities",
                        fontSize: 20,
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),

                       SizedBox(height: 10),

                      Expanded(
                        child: ListView.builder(
                          itemCount: 4,
                          itemBuilder: (context, index) {
                            final opportunityData = {
                              "job": "Garden Care",
                              "customerName": "Chamudi Weerakkody",
                              "time": "10.30 AM - 12.30 PM",
                              "date": "May 10, 2026",
                            };

                            return Dismissible(
                              key: UniqueKey(),
                              direction: DismissDirection.endToStart,
                              onDismissed: (direction) {
                                TaskManager.addTask({
                                  ...opportunityData,
                                  "status": "CANCELLED",
                                });

                                SnackBarr.showSnackBar(
                                  context,
                                  "Opportunity Declined",
                                  type: AnimatedSnackBarType.info,
                                );
                              },
                              background: Container(
                                margin:  EdgeInsets.symmetric(vertical: 5),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                alignment: Alignment.centerRight,
                                padding:  EdgeInsets.only(right: 20),
                                child:  Icon(
                                  Icons.delete_sweep,
                                  color: Colors.white,
                                  size: 30,
                                ),
                              ),
                              child: WorkRequestCard(
                                onAccept: () {
                                  TaskManager.addTask({
                                    ...opportunityData,
                                    "status": "UPCOMING",
                                  });

                                  SnackBarr.showSnackBar(
                                    context,
                                    "Opportunity Accepted!",
                                    type: AnimatedSnackBarType.success,
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
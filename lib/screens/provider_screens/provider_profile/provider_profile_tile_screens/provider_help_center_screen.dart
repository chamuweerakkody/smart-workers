import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/widgets/profile_tile_screen_header.dart'; // Note: update this import path if you store provider headers elsewhere!
import 'package:smart_workers/utils/constants/app_colors.dart';

class ProviderHelpCenterScreen extends StatefulWidget {
  const ProviderHelpCenterScreen({super.key});

  @override
  State<ProviderHelpCenterScreen> createState() => _ProviderHelpCenterScreenState();
}

class _ProviderHelpCenterScreenState extends State<ProviderHelpCenterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            ProfileTileScreenHeader(text: "Help Center"),
             SizedBox(height: 15),
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  padding:  EdgeInsets.fromLTRB(15, 10, 15, 40), 
                  decoration: BoxDecoration(
                    color: AppColors.beige,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        "Provider Support Desk",
                        color: AppColors.primaryColor,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                       SizedBox(height: 20),
                
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: HelpCenterChatCallCard(
                              icon: Icons.chat_bubble_outline_rounded,
                              mainTitle: "Provider Chat",
                              subTitle: "Response in 3m",
                            ),
                          ),
                
                           SizedBox(width: 12),
                
                          Expanded(
                            child: HelpCenterChatCallCard(
                              icon: Icons.call_outlined,
                              mainTitle: "Call Support",
                              subTitle: "Available 24/7",
                            ),
                          ),
                        ],
                      ),
                
                       SizedBox(height: 30),
                
                      CustomText(
                        "Frequently Asked Questions",
                        color: AppColors.primaryColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                       SizedBox(height: 10),
                
                      FAQCard(
                        question: "How and when do I get paid?",
                        answer:
                            "Payouts are calculated automatically after jobs are successfully marked complete. Earnings are transferred directly into your registered bank account every Friday morning.",
                      ),
                      FAQCard(
                        question: "Can I decline or cancel an accepted booking?",
                        answer: 
                            "Yes, but doing so within 3 hours of the scheduled time impacts your job completion rate and may result in a cancellation penalty deduction from your wallet.",
                      ),
                      FAQCard(
                        question: "The client isn't responding or isn't home",
                        answer: 
                            "Try calling them through the app first. If they remain unreachable after 15 minutes at the job site, document it via chat, tap 'Cancel Booking' choosing 'Client No-Show', and priority support will verify your travel allowance compensation.",
                      ),
                      FAQCard(
                        question: "What if a client files a dispute?",
                        answer: 
                            "Our resolution team reviews structural disputes within 48 hours. Always keep before-and-after photos of your handyman task saved securely as clear proof of completion.",
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FAQCard extends StatefulWidget {
  const FAQCard({required this.question, required this.answer, super.key});

  final String question;
  final String answer;

  @override
  State<FAQCard> createState() => _FAQCardState();
}

class _FAQCardState extends State<FAQCard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:  EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.beige,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: AppColors.ash.withOpacity(.2),
            offset:  Offset(0, 0),
            blurRadius: 10,
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          onExpansionChanged: (bool expanded) {
            setState(() {
              isExpanded = expanded;
            });
          },
          title: CustomText(
            widget.question,
            color: AppColors.primaryColor,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
          trailing: Icon(
            isExpanded
                ? Icons.keyboard_arrow_up_rounded
                : Icons.keyboard_arrow_down_rounded,
            color: AppColors.primaryColor,
            size: 20,
          ),
          children: [
            Padding(
              padding:  EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: CustomText(
                widget.answer,
                color: AppColors.primaryColor,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HelpCenterChatCallCard extends StatelessWidget {
  const HelpCenterChatCallCard({
    required this.mainTitle,
    required this.subTitle,
    required this.icon,
    super.key,
  });

  final String mainTitle;
  final String subTitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  EdgeInsets.symmetric(vertical: 20, horizontal: 10), // Optimized tracking to avoid text clip bounds
      decoration: BoxDecoration(
        color: AppColors.beige,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: AppColors.ash.withOpacity(.2),
            blurRadius: 10,
            offset:  Offset(0, 0),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.darkBrown, size: 30),
           SizedBox(height: 6),
          CustomText(
            mainTitle,
            fontSize: 12,
            color: AppColors.darkBrown,
            fontWeight: FontWeight.bold,
            textAlign: TextAlign.center,
          ),
           SizedBox(height: 2),
          CustomText(
            subTitle,
            color: AppColors.ash,
            fontSize: 10,
            fontWeight: FontWeight.bold,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
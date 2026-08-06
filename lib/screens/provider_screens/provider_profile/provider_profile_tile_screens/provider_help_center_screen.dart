import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/screens/provider_screens/provider_chat/provider_chat.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/widgets/profile_tile_screen_header.dart';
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
            const ProfileTileScreenHeader(text: "Help Center"),
            const SizedBox(height: 15),
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  padding: const EdgeInsets.fromLTRB(15, 10, 15, 40), 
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
                      const SizedBox(height: 20),
                
                      Center(
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ProviderChat(
                                  contactId: -100,
                                  contactName: "Service Provider Support",
                                ),
                              ),
                            );
                          },
                          child: const HelpCenterChatCallCard(
                            icon: Icons.chat_bubble_outline_rounded,
                            mainTitle: "Provider Chat",
                            subTitle: "Response in 3m",
                          ),
                        ),
                      ),
                
                      const SizedBox(height: 30),
                
                      CustomText(
                        "Frequently Asked Questions",
                        color: AppColors.primaryColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      const SizedBox(height: 10),
                
                      const FAQCard(
                        question: "How and when do I get paid?",
                        answer:
                            "Payouts are calculated automatically after jobs are successfully marked complete. Earnings are transferred directly into your registered bank account every Friday morning.",
                      ),
                      const FAQCard(
                        question: "Can I decline or cancel an accepted booking?",
                        answer: 
                            "Yes, but doing so within 3 hours of the scheduled time impacts your job completion rate and may result in a cancellation penalty deduction from your wallet.",
                      ),
                      const FAQCard(
                        question: "The client isn't responding or isn't home",
                        answer: 
                            "Try texting them through the app first. If they remain unreachable after 15 minutes at the job site, document it via chat, tap 'Cancel Booking' choosing 'Client No-Show', and priority support will verify your travel allowance compensation.",
                      ),
                      const FAQCard(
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
      margin: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.beige,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: AppColors.ash.withOpacity(.2),
            offset: const Offset(0, 0),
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
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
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
      width: 200,
      padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 15),
      decoration: BoxDecoration(
        color: AppColors.beige,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: AppColors.ash.withOpacity(.2),
            blurRadius: 10,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.darkBrown, size: 30),
          const SizedBox(height: 8),
          CustomText(
            mainTitle,
            fontSize: 14,
            color: AppColors.darkBrown,
            fontWeight: FontWeight.bold,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          CustomText(
            subTitle,
            color: AppColors.ash,
            fontSize: 11,
            fontWeight: FontWeight.bold,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
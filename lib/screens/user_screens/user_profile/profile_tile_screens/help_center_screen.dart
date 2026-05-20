import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/widgets/profile_tile_screen_header.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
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
                  padding: EdgeInsets.fromLTRB(15, 10, 15, 250),
                  margin: EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: AppColors.beige,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        "How can we help you?",
                        color: AppColors.primaryColor,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(height: 20),
                
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          HelpCenterChatCallCard(
                            icon: Icons.chat_bubble_outline_rounded,
                            mainTitle: "Chat with us",
                            subTitle: "Response in 5m",
                          ),
                
                          SizedBox(width: 15),
                
                          HelpCenterChatCallCard(
                            icon: Icons.call_outlined,
                            mainTitle: "Call Support",
                            subTitle: "Available 24/7",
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
                        question: "How to cancel my booking?",
                        answer:
                            "Go to 'Bookings Page', select your active job, and tap 'Cancel Booki'. Note: Cancellations within 2 hours may incur a fee.",
                      ),
                      FAQCard(
                        question: "How do I pay the handyman?",
                        answer: "Payment can be handled securely through the app once the job is marked as complete by the worker. You can also pay the worker by cash.",
                        ),
                      FAQCard(
                        question: "My handyman hasn't arrived",
                        answer: "Please use the 'Chat' feature to contact them. If they don't respond within 15 minutes, tap 'Call Support' above.",
                        ),
                      FAQCard(
                        question: "Refund policy",
                        answer: "Refunds are processed within 3-5 business days if the service was not performed or significantly differs from the request.",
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
            // ignore: deprecated_member_use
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
      padding: EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: AppColors.beige,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: AppColors.ash.withOpacity(.2),
            blurRadius: 10,
            offset: Offset(0, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.darkBrown, size: 30),
          CustomText(
            mainTitle,
            fontSize: 12,
            color: AppColors.darkBrown,
            fontWeight: FontWeight.bold,
          ),

          CustomText(
            subTitle,
            color: AppColors.ash,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ],
      ),
    );
  }
}

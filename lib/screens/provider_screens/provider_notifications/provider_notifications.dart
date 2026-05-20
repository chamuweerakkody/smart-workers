import 'package:flutter/material.dart';
import 'package:smart_workers/components/common_back_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/screens/user_screens/user_notifications/widgets/user_notifications_card.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ProviderNotifications extends StatefulWidget {
  const ProviderNotifications({super.key});

  @override
  State<ProviderNotifications> createState() => _ProviderNotificationsState();
}

class _ProviderNotificationsState extends State<ProviderNotifications> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              NotificationsScreenHeader(text: "Notifications"),

              Expanded(
                child: ListView.builder(
                  itemBuilder: (context, index) {
                    return UserNotificationsCard();
                  },
                  itemCount: 5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NotificationsScreenHeader extends StatelessWidget {
  const NotificationsScreenHeader({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            CommonBackButton(color: AppColors.darkBrown),
            SizedBox(width: 10),
            CustomText(
              text,
              color: AppColors.darkBrown,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Divider(thickness: 2, color: AppColors.darkBrown),
        ),
        SizedBox(height: 5),
      ],
    );
  }
}

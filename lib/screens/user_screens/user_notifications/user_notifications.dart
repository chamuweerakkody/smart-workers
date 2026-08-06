import 'package:flutter/material.dart';
import 'package:smart_workers/components/common_back_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/screens/user_screens/user_notifications/widgets/user_notifications_card.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class UserNotifications extends StatefulWidget {
  const UserNotifications({super.key});

  @override
  State<UserNotifications> createState() => _UserNotificationsState();
}

class _UserNotificationsState extends State<UserNotifications> {
  List<Map<String, dynamic>> _notifications = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  void _loadNotifications() async {
    final userId = SessionManager.userId;
    final list = await DatabaseHelper.instance.getNotificationsFor(userId);
    
    if (mounted) {
      setState(() {
        _notifications = list;
        _isLoading = false;
      });
      // Automatically mark notifications as read when viewed
      await DatabaseHelper.instance.markNotificationsAsRead(userId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              const NotificationsScreenHeader(text: "Notifications"),

              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _notifications.isEmpty
                        ? Center(
                            child: CustomText(
                              "No notifications yet.",
                              color: AppColors.ash,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        : ListView.builder(
                            itemBuilder: (context, index) {
                              final notif = _notifications[index];
                              return UserNotificationsCard(notification: notif);
                            },
                            itemCount: _notifications.length,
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
            const SizedBox(width: 10),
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
        const SizedBox(height: 5),
      ],
    );
  }
}

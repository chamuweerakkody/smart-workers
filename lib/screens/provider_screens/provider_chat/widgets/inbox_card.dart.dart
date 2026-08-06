import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/avatar_widget.dart';
import 'package:smart_workers/helpers/navigate.dart';
import 'package:smart_workers/screens/provider_screens/provider_chat/provider_chat.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class InboxCard extends StatelessWidget {
  const InboxCard({
    required this.conversation,
    super.key,
  });

  final Map<String, dynamic> conversation;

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
    final contactId = conversation['contact_id'];
    final name = conversation['name'] ?? 'John Silva';
    final lastMsg = conversation['last_message'] ?? '';
    final ts = conversation['timestamp'] ?? DateTime.now().millisecondsSinceEpoch;
    final unreadCount = conversation['unread_count'] ?? 0;
    final profilePicture = conversation['profile_picture'] ?? 'default';

    return InkWell(
      onTap: () {
        Navigate.navigateTo(
          context, 
          ProviderChat(contactId: contactId, contactName: name),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          border: const Border(
            bottom: BorderSide(color: AppColors.darkBrown),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row( 
                children: [
                  AvatarWidget(avatarType: profilePicture, size: 45, iconSize: 22),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          name,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkBrown,
                        ),
                        const SizedBox(height: 2),
                        CustomText(
                          lastMsg,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: AppColors.beige,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText(
                  _formatTimestamp(ts),
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.beige,
                ),
                if (unreadCount > 0) ...[
                  const SizedBox(height: 5),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    child: Center(
                      child: Text(
                        '$unreadCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

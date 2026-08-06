import 'dart:async';
import 'package:flutter/material.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/screens/provider_screens/provider_chat/provider_inbox.dart';
import 'package:smart_workers/screens/provider_screens/provider_home/provider_home.dart';
import 'package:smart_workers/screens/provider_screens/provider_profile/provider_profile.dart';
import 'package:smart_workers/screens/provider_screens/provider_tasks/provider_tasks.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ProviderMainScreen extends StatefulWidget {
  const ProviderMainScreen({super.key});

  @override
  State<ProviderMainScreen> createState() => _ProviderMainScreenState();
}

class _ProviderMainScreenState extends State<ProviderMainScreen> {
  final List<Widget> _screens = [
    const ProviderHome(),
    const ProviderTasks(),
    const ProviderInbox(),
    const ProviderProfile()
  ];

  int _unreadChatCount = 0;
  Timer? _badgeTimer;

  @override
  void initState() {
    super.initState();
    _startBadgeTimer();
  }

  @override
  void dispose() {
    _badgeTimer?.cancel();
    super.dispose();
  }

  void _startBadgeTimer() {
    _updateBadgeCount();
    _badgeTimer = Timer.periodic(const Duration(seconds: 2), (_) {
      _updateBadgeCount();
    });
  }

  void _updateBadgeCount() async {
    final count = await DatabaseHelper.instance.getUnreadMessageCount(SessionManager.userId);
    if (mounted && count != _unreadChatCount) {
      setState(() {
        _unreadChatCount = count;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: TaskManager.activeTabNotifier,
      builder: (context, activeIndex, child) {
        return Scaffold(
          body: _screens[activeIndex],
          bottomNavigationBar: Container(
            color: AppColors.darkBrown,
            height: 83,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                BottomNavTile(
                  icon: Icons.home_rounded,
                  size: 38,
                  isActive: activeIndex == 0,
                  onTap: () {
                    TaskManager.activeTabNotifier.value = 0;
                  },
                ),
                BottomNavTile(
                  icon: Icons.fact_check_rounded,
                  size: 34,
                  isActive: activeIndex == 1,
                  onTap: () {
                    TaskManager.activeTabNotifier.value = 1;
                  },
                ),
                BottomNavTile(
                  icon: Icons.chat_bubble_rounded,
                  size: 32,
                  isActive: activeIndex == 2,
                  badgeCount: _unreadChatCount,
                  onTap: () {
                    TaskManager.activeTabNotifier.value = 2;
                  },
                ),
                BottomNavTile(
                  icon: Icons.person,
                  size: 34,
                  isActive: activeIndex == 3,
                  onTap: () {
                    TaskManager.activeTabNotifier.value = 3;
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class BottomNavTile extends StatelessWidget {
  const BottomNavTile({
    super.key,
    required this.isActive,
    required this.onTap,
    required this.icon,
    required this.size,
    this.badgeCount = 0,
  });

  final bool isActive;
  final Function() onTap;
  final IconData icon;
  final double size;
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          onPressed: onTap,
          icon: Icon(
            icon,
            size: size,
            color: isActive ? AppColors.primaryColor : AppColors.ash,
          ),
        ),
        if (badgeCount > 0)
          Positioned(
            right: 4,
            top: 4,
            child: Container(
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
                  '$badgeCount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
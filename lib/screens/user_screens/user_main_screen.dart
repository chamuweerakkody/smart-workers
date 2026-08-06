import 'dart:async';
import 'package:flutter/material.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/screens/user_screens/user_chat/user_inbox.dart';
import 'package:smart_workers/screens/user_screens/user_bookings/user_bookings.dart';
import 'package:smart_workers/screens/user_screens/user_home/user_home.dart';
import 'package:smart_workers/screens/user_screens/user_profile/user_profile.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class UserMainScreen extends StatefulWidget {
  const UserMainScreen({super.key});

  @override
  State<UserMainScreen> createState() => _UserMainScreenState();
}

class _UserMainScreenState extends State<UserMainScreen> {
  // to store the active bottom bar index  
  int _activeIndex = 0;
  int _unreadChatCount = 0;
  int _activeBookingCount = 0;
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
    final bookingCount = await DatabaseHelper.instance.getActiveBookingCountForUser(SessionManager.userId);
    if (mounted && (count != _unreadChatCount || bookingCount != _activeBookingCount)) {
      setState(() {
        _unreadChatCount = count;
        _activeBookingCount = bookingCount;
      });
    }
  }

  // trigger when bottom bar item is clicked 
  void onItemTapped(int i) {
    setState(() {
      _activeIndex = i;
    });
  }

  // screen list
  final List<Widget> _screens = [
    UserHome(),
    UserBookings(),
    UserInbox(),
    UserProfile()
  ]; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_activeIndex],
      bottomNavigationBar: Container(
        color: AppColors.darkBrown,
        height: 83,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            BottomNavTile(
              icon: Icons.home_rounded,
              size: 35,
              isActive: _activeIndex == 0,
              onTap: () {
                onItemTapped(0);
              }
            ),
            BottomNavTile(
              icon: Icons.calendar_month_rounded,
              size: 34,
              isActive: _activeIndex == 1,
              badgeCount: _activeBookingCount,
              onTap: () {
                onItemTapped(1);
              }
            ),
            BottomNavTile(
              icon: Icons.chat_bubble_rounded,
              size: 32,
              isActive: _activeIndex == 2,
              badgeCount: _unreadChatCount,
              onTap: () {
                onItemTapped(2);
              }
            ),
            BottomNavTile(
              icon: Icons.person,
              size: 34,
              isActive: _activeIndex == 3,
              onTap: () {
                onItemTapped(3);
              }
            ),
          ]
        ),
      ),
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
import 'package:flutter/material.dart';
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
  });

  final bool isActive;
  final Function() onTap;
  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(
        icon,
        size: size,
        color: isActive ? AppColors.primaryColor : AppColors.ash,
      ),
    );
  }
}
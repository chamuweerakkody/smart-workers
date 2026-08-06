import 'dart:io';
import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/helpers/navigate.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/screens/user_screens/about_services/service_providers_list.dart';
import 'package:smart_workers/screens/user_screens/user_notifications/user_notifications.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class UserHome extends StatefulWidget {
  const UserHome({super.key});

  @override
  State<UserHome> createState() => _UserHomeState();
}

class _UserHomeState extends State<UserHome> {
  final TextEditingController _searchController = TextEditingController();

  List<Map<String, dynamic>> _allServices = [];
  List<Map<String, dynamic>> _filteredServices = [];
  int _unreadCount = 0;

  @override
  void initState() {
    super.initState();
    _loadServices();
    _searchController.addListener(_onSearchChanged);
    _loadUnreadNotifications();
  }

  void _loadServices() async {
    try {
      final dbServices = await DatabaseHelper.instance.getServices();
      final List<Map<String, dynamic>> mapped = [];
      for (var s in dbServices) {
        final name = s['name'] as String;
        final iconName = s['icon'] as String;
        mapped.add({
          "name": name,
          "icon": _getServiceIcon(iconName),
        });
      }
      if (!mounted) return;
      setState(() {
        _allServices = mapped;
        _filteredServices = List.from(mapped);
      });
    } catch (e) {
      debugPrint("Failed to load services: $e");
    }
  }

  dynamic _getServiceIcon(String iconName) {
    if (iconName.startsWith('assets/')) {
      return iconName;
    }
    if (iconName.contains('/') || iconName.contains('\\')) {
      return File(iconName);
    }
    switch (iconName) {
      case 'plumbing':
        return Icons.plumbing_rounded;
      case 'electrical_services':
        return Icons.electrical_services_rounded;
      case 'construction':
        return Icons.construction_rounded;
      case 'format_paint':
        return Icons.format_paint_rounded;
      default:
        return Icons.handyman_rounded;
    }
  }

  void _loadUnreadNotifications() async {
    try {
      final list = await DatabaseHelper.instance.getNotificationsFor(SessionManager.userId);
      final count = list.where((n) => n['is_read'] == 0).length;
      if (!mounted) return;
      setState(() {
        _unreadCount = count;
      });
    } catch (e) {
      debugPrint("Failed to load notifications: $e");
    }
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase().trim();
    setState(() {
      if (query.isEmpty) {
        _filteredServices = List.from(_allServices);
      } else {
        _filteredServices = _allServices.where((service) {
          final name = service["name"].toString().toLowerCase();
          return name.contains(query);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final userName = SessionManager.userName;

    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: CustomText(
                      "Hello, $userName!",
                      color: AppColors.darkBrown,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const UserNotifications()),
                      );
                      _loadUnreadNotifications();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Icon(
                            Icons.notifications_rounded,
                            size: 32,
                            color: AppColors.darkBrown,
                          ),
                          if (_unreadCount > 0)
                            Positioned(
                              right: -2,
                              top: -2,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                                constraints: const BoxConstraints(
                                  minWidth: 16,
                                  minHeight: 16,
                                ),
                                child: Text(
                                  '$_unreadCount',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.darkBrown,
                  borderRadius: BorderRadius.circular(100),
                ),
                width: double.infinity,
                child: TextField(
                  controller: _searchController,
                  obscureText: false,
                  style: TextStyle(color: AppColors.beige),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(vertical: 15),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide: BorderSide(color: AppColors.darkBrown),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide: BorderSide(color: AppColors.primaryColor),
                    ),
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: AppColors.beige,
                    ),
                    label: CustomText(
                      "Search Services",
                      color: AppColors.beige,
                    ),
                    hintText: "Enter Your Service",
                    hintStyle: TextStyle(color: AppColors.beige.withOpacity(0.6)),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              Expanded(
                child: _filteredServices.isEmpty
                    ? Center(
                        child: CustomText(
                          "No services found",
                          color: AppColors.ash,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    : GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 0.8,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 25,
                        ),
                        itemCount: _filteredServices.length,
                        itemBuilder: (context, index) {
                          final service = _filteredServices[index];
                          return ServiceTile(
                            name: service["name"],
                            icon: service["icon"],
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ServiceTile extends StatelessWidget {
  const ServiceTile({required this.name, required this.icon, super.key});

  final String name;
  final dynamic icon;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigate.navigateTo(context, ServiceProvidersList(serviceName: name));
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.beige,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColors.darkBrown.withOpacity(0.1),
              offset: const Offset(0, 4),
              blurRadius: 6,
            )
          ],
        ),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: icon is IconData
                    ? Icon(
                        icon as IconData,
                        size: 45,
                        color: AppColors.primaryColor,
                      )
                    : icon is File
                        ? ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(12),
                              topRight: Radius.circular(12),
                            ),
                            child: Image.file(
                              icon as File,
                              height: double.infinity,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          )
                        : Image.asset(
                            icon as String,
                            height: 70,
                            width: 70,
                            fit: BoxFit.contain,
                          ),
              ),
            ),
            Container(
              height: 38,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.darkBrown,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                ),
              ),
              child: Center(
                child: CustomText(
                  name,
                  color: AppColors.beige,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

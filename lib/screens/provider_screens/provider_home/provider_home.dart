import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/helpers/snack_bar.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/screens/provider_screens/provider_home/widgets/reminder.dart';
import 'package:smart_workers/screens/provider_screens/provider_home/widgets/work_request_card.dart';
import 'package:smart_workers/screens/provider_screens/provider_notifications/provider_notifications.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';
import 'package:smart_workers/screens/provider_screens/provider_tasks/provider_tasks.dart';

class ProviderHome extends StatefulWidget {
  const ProviderHome({super.key});

  @override
  State<ProviderHome> createState() => _ProviderHomeState();
}

class _ProviderHomeState extends State<ProviderHome> {
  bool _isLoading = true;
  double _todayEarnings = 0.0;
  int _todayJobsDone = 0;
  int _unreadNotificationsCount = 0;
  
  List<Map<String, dynamic>> _opportunities = [];
  Map<String, dynamic>? _nextBooking;

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
  }

  void _loadDashboardData() async {
    final workerId = SessionManager.userId;
    
    // 1. Fetch ALL bookings to compute Today's Earnings and Jobs Done
    final allList = await DatabaseHelper.instance.getBookingsForWorker(workerId, 'ALL');
    final todayStr = DateFormat('dd MMM yyyy').format(DateTime.now());
    
    double earningsSum = 0.0;
    int jobsCount = 0;

    for (var b in allList) {
      final status = b['status'] ?? 'PENDING';
      if (status == 'COMPLETED') {
        jobsCount++;
        
        final paymentDate = b['payment_date'];
        final paymentDateStr = (paymentDate == null || paymentDate.toString().trim().isEmpty)
            ? todayStr
            : paymentDate.toString();

        if (paymentDateStr == todayStr) {
          final totalPayment = b['total_payment'] ?? '';
          // Only add card payments to Today's Earnings (Cash is paid physical hand-to-hand)
          if (totalPayment.toString().contains('Card')) {
            final basePay = (b['base_payment'] as num?)?.toDouble() ?? 0.0;
            final providerFee = (b['provider_fee'] as num?)?.toDouble() ?? 0.0;
            earningsSum += basePay - providerFee;
          }
        }
      }
    }

    // Date/Time Parsing Helper for sorting
    DateTime parseBookingDateTime(Map<String, dynamic> b) {
      try {
        final dateStr = b['booking_date'] ?? '';
        final timeStr = (b['booking_time'] ?? '').split(' - ')[0].trim();
        final combined = "$dateStr $timeStr";
        return DateFormat("dd MMM yyyy hh:mm a").parse(combined);
      } catch (_) {
        return DateTime.fromMillisecondsSinceEpoch(0);
      }
    }

    // 2. Fetch Pending Bookings for New Opportunities (Sorted Ascending - soonest first)
    final pendingList = await DatabaseHelper.instance.getBookingsForWorker(workerId, 'PENDING');
    final sortedOpportunities = List<Map<String, dynamic>>.from(pendingList);
    sortedOpportunities.sort((a, b) => parseBookingDateTime(a).compareTo(parseBookingDateTime(b)));

    // 3. Fetch Upcoming Schedule (ACCEPTED or STARTED) (Sorted Ascending - soonest first)
    final upcomingList = await DatabaseHelper.instance.getBookingsForWorker(workerId, 'ACCEPTED');
    final startedList = await DatabaseHelper.instance.getBookingsForWorker(workerId, 'STARTED');
    
    final allUpcoming = [...startedList, ...upcomingList];
    allUpcoming.sort((a, b) => parseBookingDateTime(a).compareTo(parseBookingDateTime(b)));

    Map<String, dynamic>? nearest;
    if (allUpcoming.isNotEmpty) {
      nearest = allUpcoming.first;
    }

    // 4. Load Unread Notifications
    final notificationList = await DatabaseHelper.instance.getNotificationsFor(workerId);
    final unreadCount = notificationList.where((n) => n['is_read'] == 0).length;

    if (!mounted) return;
    setState(() {
      _todayEarnings = earningsSum;
      _todayJobsDone = jobsCount;
      _opportunities = sortedOpportunities;
      _nextBooking = nearest;
      _unreadNotificationsCount = unreadCount;
      _isLoading = false;
    });
  }

  void _acceptOpportunity(Map<String, dynamic> opportunity) async {
    final bookingId = opportunity['id'];
    if (bookingId == null) return;

    await DatabaseHelper.instance.updateBookingStatus(bookingId, 'ACCEPTED');
    SnackBarr.showSnackBar(
      context,
      "Opportunity Accepted!",
      type: AnimatedSnackBarType.success,
    );
    
    // Refresh Tasks State too so lists are in-sync
    await TaskManager.loadTasksFromDatabase();
    _loadDashboardData();
  }

  void _declineOpportunity(Map<String, dynamic> opportunity) async {
    final bookingId = opportunity['id'];
    if (bookingId == null) return;

    await DatabaseHelper.instance.updateBookingStatus(bookingId, 'CANCELLED');
    SnackBarr.showSnackBar(
      context,
      "Opportunity Declined.",
      type: AnimatedSnackBarType.info,
    );

    // Refresh Tasks State too so lists are in-sync
    await TaskManager.loadTasksFromDatabase();
    _loadDashboardData();
  }

  @override
  Widget build(BuildContext context) {
    final firstName = SessionManager.userName.split(' ').first;

    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 7),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    "Hello, $firstName!",
                    color: AppColors.darkBrown,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),

                  InkWell(
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ProviderNotifications()),
                      );
                      _loadDashboardData();
                    },
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Icon(
                          Icons.notifications_rounded,
                          size: 32,
                          color: AppColors.darkBrown,
                        ),
                        if (_unreadNotificationsCount > 0)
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
                                '$_unreadNotificationsCount',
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
                ],
              ),
              const SizedBox(height: 30),

              Row(
                children: [
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(left: 10, right: 5),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        // ignore: deprecated_member_use
                        color: AppColors.beige.withOpacity(.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.savings_rounded,
                            color: Colors.green,
                            size: 30,
                          ),
                          const SizedBox(height: 5),
                          CustomText(
                            "Rs. ${_todayEarnings.toStringAsFixed(0)}",
                            color: AppColors.primaryColor,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          const SizedBox(height: 5),
                          CustomText(
                            "Today's Earnings",
                            color: AppColors.ash,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(left: 5, right: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        // ignore: deprecated_member_use
                        color: AppColors.beige.withOpacity(.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.check_circle_outline_rounded,
                            color: Colors.orange,
                            size: 30,
                          ),
                          const SizedBox(height: 5),
                          CustomText(
                            "$_todayJobsDone",
                            color: AppColors.primaryColor,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          const SizedBox(height: 5),
                          CustomText(
                            "Jobs Done",
                            color: AppColors.ash,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 25),
                  decoration: BoxDecoration(
                    color: AppColors.beige,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Dynamic Reminder Widget
                      if (_nextBooking != null) ...[
                        Reminder(booking: _nextBooking!),
                        const SizedBox(height: 25),
                      ],
                      
                      CustomText(
                        "New Opportunities",
                        fontSize: 20,
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),

                      const SizedBox(height: 10),

                      Expanded(
                        child: _isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : _opportunities.isEmpty
                                ? Center(
                                    child: CustomText(
                                      "No opportunities yet.",
                                      color: AppColors.primaryColor.withOpacity(0.5),
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  )
                                : ListView.builder(
                                    itemCount: _opportunities.length,
                                    itemBuilder: (context, index) {
                                      final opportunity = _opportunities[index];

                                      return Dismissible(
                                        key: Key("opp_${opportunity['id']}"),
                                        direction: DismissDirection.endToStart,
                                        onDismissed: (direction) {
                                          _declineOpportunity(opportunity);
                                        },
                                        background: Container(
                                          margin: const EdgeInsets.symmetric(vertical: 5),
                                          decoration: BoxDecoration(
                                            color: Colors.red,
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          alignment: Alignment.centerRight,
                                          padding: const EdgeInsets.only(right: 20),
                                          child: const Icon(
                                            Icons.delete_sweep,
                                            color: Colors.white,
                                            size: 30,
                                          ),
                                        ),
                                        child: WorkRequestCard(
                                          booking: opportunity,
                                          onAccept: () => _acceptOpportunity(opportunity),
                                        ),
                                      );
                                    },
                                  ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
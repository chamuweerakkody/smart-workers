import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sqflite/sqflite.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/avatar_widget.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';
import 'package:smart_workers/screens/admin/admin_support_chat.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'dart:typed_data';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isLoading = true;

  // Overview stats
  int _totalUsers = 0;
  int _totalCustomers = 0;
  int _totalWorkers = 0;
  int _pendingWorkersCount = 0;
  int _totalBookings = 0;
  double _platformVolume = 0.0;
  double _customerAppRevenue = 0.0;
  double _providerAppRevenue = 0.0;
  Map<String, int> _bookingStatusCounts = {
    'PENDING': 0,
    'ACCEPTED': 0,
    'STARTED': 0,
    'COMPLETED': 0,
    'CANCELLED': 0,
  };

  // Data lists
  List<Map<String, dynamic>> _users = [];
  List<Map<String, dynamic>> _filteredUsers = [];
  List<Map<String, dynamic>> _bookings = [];
  List<Map<String, dynamic>> _messages = [];
  DateTime? _clientStartDate;
  DateTime? _clientEndDate;
  DateTime? _workerStartDate;
  DateTime? _workerEndDate;
  DateTime? _bookingStartDate;
  DateTime? _bookingEndDate;
  List<Map<String, dynamic>> _filteredBookings = [];
  final TextEditingController _bookingSearchController = TextEditingController();
  List<Map<String, dynamic>> _platformThreads = [];
  bool _isLoadingPlatform = false;

  // Support desk state
  List<Map<String, dynamic>> _supportThreads = [];
  bool _isLoadingSupport = true;
  String _chatViewMode = 'Support';

  // Filters
  final TextEditingController _userSearchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        _loadAdminData();
      }
    });
    _loadAdminData();
    _userSearchController.addListener(_filterUsers);
    _bookingSearchController.addListener(_filterBookings);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _userSearchController.dispose();
    _bookingSearchController.dispose();
    super.dispose();
  }

  void _loadAdminData() async {
    setState(() {
      _isLoading = true;
    });

    final usersList = await DatabaseHelper.instance.getAllUsers();
    final bookingsList = await DatabaseHelper.instance.getAllBookings();
    final messagesList = await DatabaseHelper.instance.getAllMessages();
    _loadSupportDeskData();

    // Compute stats
    int customers = 0;
    int workers = 0;
    int pendingWorkers = 0;
    for (var u in usersList) {
      if (u['role'] == 'Smart User') {
        customers++;
      } else {
        workers++;
        if (u['is_verified'] != 1) {
          pendingWorkers++;
        }
      }
    }

    double volume = 0.0;
    double customerRevenueSum = 0.0;
    double providerRevenueSum = 0.0;
    Map<String, int> statusCounts = {
      'PENDING': 0,
      'ACCEPTED': 0,
      'STARTED': 0,
      'COMPLETED': 0,
      'CANCELLED': 0,
    };

    for (var b in bookingsList) {
      final status = b['status'] ?? 'PENDING';
      statusCounts[status] = (statusCounts[status] ?? 0) + 1;

      if (status == 'COMPLETED') {
        double basePay = (b['base_payment'] as num?)?.toDouble() ?? 0.0;
        double clientFee = (b['client_fee'] as num?)?.toDouble() ?? 0.0;
        double providerFee = (b['provider_fee'] as num?)?.toDouble() ?? 0.0;

        // Fallback: if fee columns are 0 but basePay exists, compute 5% fees
        if (basePay == 0.0) {
          final totalPaymentStr = b['total_payment']?.toString() ?? '';
          final amountMatch = RegExp(r'Rs\.\s*([\d.]+)').firstMatch(totalPaymentStr);
          if (amountMatch != null) {
            final totalPaid = double.tryParse(amountMatch.group(1) ?? '0') ?? 0.0;
            basePay = totalPaid / 1.05;
            clientFee = totalPaid - basePay;
            providerFee = basePay * 0.05;
          }
        }
        if (basePay > 0.0 && clientFee == 0.0) clientFee = basePay * 0.05;
        if (basePay > 0.0 && providerFee == 0.0) providerFee = basePay * 0.05;

        volume += basePay + clientFee;
        customerRevenueSum += clientFee;
        providerRevenueSum += providerFee;
      }
    }

    if (!mounted) return;
    setState(() {
      _users = usersList;
      _bookings = bookingsList;
      _messages = messagesList;

      _totalUsers = usersList.length;
      _totalCustomers = customers;
      _totalWorkers = workers;
      _pendingWorkersCount = pendingWorkers;
      _totalBookings = bookingsList.length;
      _bookingStatusCounts = statusCounts;
      _platformVolume = volume;
      _customerAppRevenue = customerRevenueSum;
      _providerAppRevenue = providerRevenueSum;

      _isLoading = false;
    });
    _filterUsers();
    _filterBookings();
  }

  void _filterUsers() {
    final query = _userSearchController.text.toLowerCase().trim();
    setState(() {
      _filteredUsers = _users.where((u) {
        bool matchesQuery = true;
        if (query.isNotEmpty) {
          final name = (u['name'] ?? '').toString().toLowerCase();
          final phone = (u['phone'] ?? '').toString().toLowerCase();
          final email = (u['email'] ?? '').toString().toLowerCase();
          matchesQuery = name.contains(query) || phone.contains(query) || email.contains(query);
        }

        bool matchesDate = true;
        final isClient = u['role'] == 'Smart User';
        final filterStart = isClient ? _clientStartDate : _workerStartDate;
        final filterEnd = isClient ? _clientEndDate : _workerEndDate;

        if (filterStart != null && filterEnd != null) {
          final createdAtStr = u['created_at']?.toString().trim() ?? '';
          if (createdAtStr.isNotEmpty) {
            try {
              final regDate = DateTime.parse(createdAtStr);
              final cleanReg = DateTime(regDate.year, regDate.month, regDate.day);
              final cleanStart = DateTime(filterStart.year, filterStart.month, filterStart.day);
              final cleanEnd = DateTime(filterEnd.year, filterEnd.month, filterEnd.day);
              matchesDate = (cleanReg.isAfter(cleanStart) || cleanReg.isAtSameMomentAs(cleanStart)) &&
                           (cleanReg.isBefore(cleanEnd) || cleanReg.isAtSameMomentAs(cleanEnd));
            } catch (_) {
              matchesDate = false;
            }
          } else {
            matchesDate = false;
          }
        }
        return matchesQuery && matchesDate;
      }).toList();
    });
  }

  Future<void> _selectDateRange(BuildContext context, String role) async {
    final isClient = role == 'Smart User';
    final isWorker = role == 'Smart Worker';
    final isBooking = role == 'Booking';
    final currentStart = isClient ? _clientStartDate : (isWorker ? _workerStartDate : _bookingStartDate);
    final currentEnd = isClient ? _clientEndDate : (isWorker ? _workerEndDate : _bookingEndDate);

    final initialDateRange = currentStart != null && currentEnd != null
        ? DateTimeRange(start: currentStart, end: currentEnd)
        : null;

    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      initialDateRange: initialDateRange,
      firstDate: DateTime(2025, 1, 1),
      lastDate: DateTime(2030, 12, 31),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryColor,
              onPrimary: AppColors.beige,
              surface: AppColors.beige,
              onSurface: AppColors.primaryColor,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isClient) {
          _clientStartDate = picked.start;
          _clientEndDate = picked.end;
        } else if (isWorker) {
          _workerStartDate = picked.start;
          _workerEndDate = picked.end;
        } else {
          _bookingStartDate = picked.start;
          _bookingEndDate = picked.end;
        }
      });
      if (isBooking) {
        _filterBookings();
      } else {
        _filterUsers();
      }
    }
  }

  void _clearDateFilter(String role) {
    setState(() {
      if (role == 'Smart User') {
        _clientStartDate = null;
        _clientEndDate = null;
      } else if (role == 'Smart Worker') {
        _workerStartDate = null;
        _workerEndDate = null;
      } else {
        _bookingStartDate = null;
        _bookingEndDate = null;
      }
    });
    if (role == 'Booking') {
      _filterBookings();
    } else {
      _filterUsers();
    }
  }

  void _filterBookings() {
    final query = _bookingSearchController.text.toLowerCase().trim();
    setState(() {
      _filteredBookings = _bookings.where((b) {
        bool matchesQuery = true;
        if (query.isNotEmpty) {
          final service = (b['service_name'] ?? '').toString().toLowerCase();
          final client = (b['customer_real_name'] ?? b['customer_name'] ?? '').toString().toLowerCase();
          final worker = (b['worker_real_name'] ?? '').toString().toLowerCase();
          final status = (b['status'] ?? '').toString().toLowerCase();
          matchesQuery = service.contains(query) || client.contains(query) || worker.contains(query) || status.contains(query);
        }

        bool matchesDate = true;
        if (_bookingStartDate != null && _bookingEndDate != null) {
          final dateStr = b['booking_date']?.toString().trim() ?? '';
          if (dateStr.isNotEmpty) {
            try {
              final bookingDate = DateFormat('dd MMM yyyy').parse(dateStr);
              final cleanBooking = DateTime(bookingDate.year, bookingDate.month, bookingDate.day);
              final cleanStart = DateTime(_bookingStartDate!.year, _bookingStartDate!.month, _bookingStartDate!.day);
              final cleanEnd = DateTime(_bookingEndDate!.year, _bookingEndDate!.month, _bookingEndDate!.day);
              matchesDate = (cleanBooking.isAfter(cleanStart) || cleanBooking.isAtSameMomentAs(cleanStart)) &&
                           (cleanBooking.isBefore(cleanEnd) || cleanBooking.isAtSameMomentAs(cleanEnd));
            } catch (_) {
              matchesDate = false;
            }
          } else {
            matchesDate = false;
          }
        }
        return matchesQuery && matchesDate;
      }).toList();
    });
  }

  void _deleteUser(int userId, String name) async {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.darkBrown,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: CustomText("Confirm Deletion", color: AppColors.yellow, fontSize: 18, fontWeight: FontWeight.bold),
          content: CustomText("Are you sure you want to delete user $name? All associated bookings, details, and message history will be permanently wiped.", color: AppColors.beige, fontSize: 14),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: CustomText("Cancel", color: AppColors.beige, fontWeight: FontWeight.bold),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () async {
                Navigator.pop(context);
                await DatabaseHelper.instance.deleteUser(userId);
                _loadAdminData();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("User $name deleted successfully."), backgroundColor: Colors.red),
                );
              },
              child: CustomText("Delete", color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        );
      },
    );
  }

  void _cancelBooking(int bookingId) async {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.darkBrown,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: CustomText("Confirm Cancellation", color: AppColors.yellow, fontSize: 18, fontWeight: FontWeight.bold),
          content: CustomText("Are you sure you want to cancel this booking from admin authority?", color: AppColors.beige, fontSize: 14),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: CustomText("Close", color: AppColors.beige, fontWeight: FontWeight.bold),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () async {
                Navigator.pop(context);
                await DatabaseHelper.instance.updateBookingStatus(bookingId, 'CANCELLED');
                _loadAdminData();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Booking cancelled by administrator."), backgroundColor: Colors.red),
                );
              },
              child: CustomText("Cancel Booking", color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        );
      },
    );
  }

  void _showManageServicesBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.darkBrown,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) {
        final TextEditingController addServiceController = TextEditingController();
        File? pickedServiceImage;
        return StatefulBuilder(
          builder: (context, setBottomSheetState) {
            return FutureBuilder<List<Map<String, dynamic>>>(
              future: DatabaseHelper.instance.getServices(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const SizedBox(
                    height: 300,
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                final list = snapshot.data ?? [];
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom + 20,
                    left: 20,
                    right: 20,
                    top: 20,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            "Manage Service Categories",
                            color: AppColors.yellow,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          IconButton(
                            icon: Icon(Icons.close_rounded, color: AppColors.beige),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      CustomText(
                        "Delete existing categories or add new ones. Changes will propagate globally.",
                        color: AppColors.beige.withOpacity(0.8),
                        fontSize: 12,
                      ),
                      const SizedBox(height: 15),
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight: MediaQuery.of(context).size.height * 0.4,
                        ),
                        child: list.isEmpty
                            ? Center(
                                child: CustomText("No service categories found.", color: AppColors.ash, fontSize: 14),
                              )
                            : ListView.builder(
                                shrinkWrap: true,
                                itemCount: list.length,
                                itemBuilder: (context, index) {
                                  final s = list[index];
                                  final id = s['id'] as int;
                                  final name = s['name'] as String;
                                  return Card(
                                    color: AppColors.primaryColor,
                                    margin: const EdgeInsets.symmetric(vertical: 4),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: ListTile(
                                      title: CustomText(name, color: AppColors.yellow, fontWeight: FontWeight.bold, fontSize: 14),
                                      trailing: IconButton(
                                        icon: const Icon(Icons.delete_outline_rounded, color: Colors.red),
                                        onPressed: () async {
                                          showDialog(
                                            context: context,
                                            builder: (ctx) => AlertDialog(
                                              backgroundColor: AppColors.darkBrown,
                                              title: CustomText("Delete Category", color: AppColors.yellow, fontWeight: FontWeight.bold, fontSize: 16),
                                              content: CustomText("Are you sure you want to delete '$name'? Workers offering this service will no longer be listed under it.", color: AppColors.beige, fontSize: 13),
                                              actions: [
                                                TextButton(
                                                  onPressed: () => Navigator.pop(ctx),
                                                  child: CustomText("Cancel", color: AppColors.beige),
                                                ),
                                                ElevatedButton(
                                                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                                                  onPressed: () async {
                                                    final navigator = Navigator.of(ctx);
                                                    await DatabaseHelper.instance.deleteService(id);
                                                    navigator.pop();
                                                    setBottomSheetState(() {});
                                                    _loadAdminData(); // Refresh main admin workers list too!
                                                  },
                                                  child: CustomText("Delete", color: Colors.white, fontWeight: FontWeight.bold),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  );
                                },
                              ),
                      ),
                      const SizedBox(height: 15),
                      const Divider(color: Colors.white30),
                      const SizedBox(height: 10),
                      CustomText("Add New Category", color: AppColors.yellow, fontWeight: FontWeight.bold, fontSize: 14),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () async {
                              final picker = ImagePicker();
                              final pickedFile = await picker.pickImage(
                                source: ImageSource.gallery,
                                maxWidth: 400,
                                maxHeight: 400,
                                imageQuality: 85,
                              );
                              if (pickedFile != null) {
                                setBottomSheetState(() {
                                  pickedServiceImage = File(pickedFile.path);
                                });
                              }
                            },
                            child: Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: AppColors.primaryColor,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: AppColors.yellow.withOpacity(0.5)),
                              ),
                              child: pickedServiceImage != null
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(9),
                                      child: Image.file(
                                        pickedServiceImage!,
                                        fit: BoxFit.cover,
                                        width: 60,
                                        height: 60,
                                      ),
                                    )
                                  : Icon(Icons.add_a_photo_rounded, color: AppColors.yellow, size: 24),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: addServiceController,
                              style: TextStyle(color: AppColors.yellow),
                              decoration: InputDecoration(
                                hintText: "Category Name (e.g. Electrician)",
                                hintStyle: TextStyle(color: AppColors.ash),
                                filled: true,
                                fillColor: AppColors.primaryColor,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                              textCapitalization: TextCapitalization.words,
                            ),
                          ),
                          const SizedBox(width: 10),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.yellow,
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: () async {
                              final nameVal = addServiceController.text.trim();
                              if (nameVal.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text("Category name cannot be empty."), backgroundColor: Colors.red),
                                );
                                return;
                              }

                              final scaffoldMessenger = ScaffoldMessenger.of(context);

                              String iconVal = 'handyman';
                              if (pickedServiceImage != null) {
                                try {
                                  final dbPath = await getDatabasesPath();
                                  final fileName = 'service_${DateTime.now().millisecondsSinceEpoch}.jpg';
                                  iconVal = '$dbPath/$fileName';
                                  await pickedServiceImage!.copy(iconVal);
                                } catch (e) {
                                  debugPrint("Failed to copy custom category icon: $e");
                                }
                              }
                              
                              final res = await DatabaseHelper.instance.addService(nameVal, iconVal);
                              if (res == -1) {
                                scaffoldMessenger.showSnackBar(
                                  SnackBar(content: Text("Category '$nameVal' already exists."), backgroundColor: Colors.red),
                                );
                              } else {
                                addServiceController.clear();
                                setBottomSheetState(() {
                                  pickedServiceImage = null;
                                });
                                _loadAdminData(); // Refresh workers view
                                scaffoldMessenger.showSnackBar(
                                  SnackBar(content: Text("Category '$nameVal' added!"), backgroundColor: Colors.green),
                                );
                              }
                            },
                            child: CustomText("Add", color: AppColors.darkBrown, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      appBar: AppBar(
        backgroundColor: AppColors.darkBrown,
        elevation: 0,
        title: CustomText("Admin Panel", color: AppColors.yellow, fontSize: 22, fontWeight: FontWeight.bold),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.yellow),
          onPressed: () => Navigator.pop(context),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.yellow,
          unselectedLabelColor: AppColors.beige.withOpacity(0.5),
          indicatorColor: AppColors.yellow,
          tabs: [
            const Tab(icon: Icon(Icons.analytics_rounded), text: "Overview"),
            const Tab(icon: Icon(Icons.person_outline_rounded), text: "Clients"),
            Tab(
              icon: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(Icons.engineering_rounded),
                  if (_pendingWorkersCount > 0)
                    Positioned(
                      top: -4,
                      right: -10,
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
                        child: Center(
                          child: Text(
                            "$_pendingWorkersCount",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              text: "Workers",
            ),
            const Tab(icon: Icon(Icons.calendar_month_rounded), text: "Bookings"),
            const Tab(icon: Icon(Icons.question_answer_rounded), text: "Chats"),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: [
                _buildOverviewTab(),
                _buildClientsTab(),
                _buildWorkersTab(),
                _buildBookingsTab(),
                _buildChatsTab(),
              ],
            ),
    );
  }

  Widget _buildOverviewTab() {
    return RefreshIndicator(
      onRefresh: () async => _loadAdminData(),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText("Platform Performance", color: AppColors.darkBrown, fontSize: 20, fontWeight: FontWeight.bold),
            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: _buildMetricCard(
                    "TOTAL USERS",
                    "$_totalUsers",
                    "Workers: $_totalWorkers\nClients: $_totalCustomers",
                    Icons.people_alt_rounded,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildMetricCard(
                    "TOTAL TRANSACTION VOLUME",
                    "${_platformVolume.toStringAsFixed(2)} LKR",
                    "Calculated from completed tasks",
                    Icons.monetization_on_rounded,
                    Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: _buildMetricCard(
                    "TOTAL BOOKINGS",
                    "$_totalBookings",
                    "All platform scheduled services",
                    Icons.calendar_month_rounded,
                    Colors.orange,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildMetricCard(
                    "COMPLETED JOBS",
                    "${_bookingStatusCounts['COMPLETED'] ?? 0}",
                    "Completion Rate: ${((_bookingStatusCounts['COMPLETED'] ?? 0) / (_totalBookings > 0 ? _totalBookings : 1) * 100).toStringAsFixed(0)}%",
                    Icons.verified_rounded,
                    Colors.purple,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: _buildMetricCard(
                    "CUSTOMER APP REVENUE (5%)",
                    "${_customerAppRevenue.toStringAsFixed(2)} LKR",
                    "Fees paid by clients on bookings",
                    Icons.account_balance_wallet_rounded,
                    Colors.teal,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildMetricCard(
                    "PROVIDER APP REVENUE (5%)",
                    "${_providerAppRevenue.toStringAsFixed(2)} LKR",
                    "Charges deducted from worker pay",
                    Icons.payments_rounded,
                    Colors.redAccent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),

            CustomText("Booking Status Overview", color: AppColors.darkBrown, fontSize: 20, fontWeight: FontWeight.bold),
            const SizedBox(height: 15),

            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: AppColors.beige,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  _buildStatusRow("PENDING", _bookingStatusCounts['PENDING'] ?? 0, Colors.blue),
                  _buildStatusRow("ACCEPTED", _bookingStatusCounts['ACCEPTED'] ?? 0, Colors.teal),
                  _buildStatusRow("STARTED (ONGOING)", _bookingStatusCounts['STARTED'] ?? 0, Colors.orange),
                  _buildStatusRow("COMPLETED", _bookingStatusCounts['COMPLETED'] ?? 0, Colors.green),
                  _buildStatusRow("CANCELLED", _bookingStatusCounts['CANCELLED'] ?? 0, Colors.red),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricCard(String title, String value, String sub, IconData icon, Color accentColor) {
    return Container(
      padding: const EdgeInsets.all(15),
      height: 150,
      decoration: BoxDecoration(
        color: AppColors.beige,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: AppColors.darkBrown.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: CustomText(
                  title,
                  fontSize: 11,
                  color: AppColors.ash,
                  fontWeight: FontWeight.bold,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(icon, color: accentColor, size: 24),
            ],
          ),
          const Spacer(),
          CustomText(
            value,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryColor,
          ),
          const SizedBox(height: 4),
          CustomText(
            sub,
            fontSize: 11,
            color: AppColors.ash,
          ),
        ],
      ),
    );
  }

  Widget _buildStatusRow(String status, int count, Color color) {
    final percentage = _totalBookings > 0 ? (count / _totalBookings) : 0.0;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(status, color: AppColors.primaryColor, fontWeight: FontWeight.bold, fontSize: 13),
              CustomText("$count (${(percentage * 100).toStringAsFixed(0)}%)", color: AppColors.primaryColor, fontWeight: FontWeight.bold, fontSize: 13),
            ],
          ),
          const SizedBox(height: 5),
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: LinearProgressIndicator(
              value: percentage,
              backgroundColor: AppColors.primaryColor.withOpacity(0.1),
              color: color,
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkerDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText("$label: ", color: AppColors.ash, fontSize: 13, fontWeight: FontWeight.bold),
          Expanded(
            child: CustomText(value, color: AppColors.primaryColor, fontSize: 13),
          ),
        ],
      ),
    );
  }

  String _getRegisteredDaysText(dynamic createdAtVal) {
    if (createdAtVal == null || createdAtVal.toString().trim().isEmpty) {
      return "Registered: 3 days ago";
    }
    try {
      final regDate = DateTime.parse(createdAtVal.toString());
      final now = DateTime.now();
      final cleanRegDate = DateTime(regDate.year, regDate.month, regDate.day);
      final cleanNow = DateTime(now.year, now.month, now.day);
      final diff = cleanNow.difference(cleanRegDate).inDays;
      if (diff <= 0) {
        return "Registered: Today";
      } else if (diff == 1) {
        return "Registered: Yesterday";
      } else {
        return "Registered: $diff days ago";
      }
    } catch (e) {
      return "Registered: 3 days ago";
    }
  }

  Widget _buildFilteredReportCard(String role, List<Map<String, dynamic>> userList) {
    final filterStart = role == 'Smart User' ? _clientStartDate : _workerStartDate;
    final filterEnd = role == 'Smart User' ? _clientEndDate : _workerEndDate;
    final startStr = DateFormat('dd MMM yyyy').format(filterStart!);
    final endStr = DateFormat('dd MMM yyyy').format(filterEnd!);
    
    int newRegistrations = userList.length;
    int activeUsers = 0;
    int totalBookingsCount = 0;
    double totalAmount = 0.0;
    double totalAppRevenue = 0.0;

    if (role == 'Smart User') {
      activeUsers = userList.where((c) => _bookings.any((b) => b['user_id'] == c['id'])).length;
      final clientBookings = _bookings.where((b) => userList.any((c) => c['id'] == b['user_id'])).toList();
      totalBookingsCount = clientBookings.length;
      for (var b in clientBookings) {
        if (b['status'] == 'COMPLETED') {
          final basePay = (b['base_payment'] as num?)?.toDouble() ?? 0.0;
          final clientFee = (b['client_fee'] as num?)?.toDouble() ?? 0.0;
          totalAmount += basePay + clientFee;
          totalAppRevenue += clientFee;
        }
      }
    } else {
      activeUsers = userList.where((w) => _bookings.any((b) => b['worker_id'] == w['id'])).length;
      final workerBookings = _bookings.where((b) => userList.any((w) => w['id'] == b['worker_id'])).toList();
      totalBookingsCount = workerBookings.length;
      for (var b in workerBookings) {
        if (b['status'] == 'COMPLETED') {
          final basePay = (b['base_payment'] as num?)?.toDouble() ?? 0.0;
          final providerFee = (b['provider_fee'] as num?)?.toDouble() ?? 0.0;
          totalAmount += basePay - providerFee;
          totalAppRevenue += providerFee;
        }
      }
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.beige,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.primaryColor, width: 2),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.assessment_rounded, color: AppColors.primaryColor, size: 22),
                  const SizedBox(width: 8),
                  CustomText(
                    "${role == 'Smart User' ? 'Client' : 'Worker'} Report Summary",
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ],
              ),
              InkWell(
                onTap: () => _exportAndShowReport(role, userList, startStr, endStr, newRegistrations, activeUsers, totalBookingsCount, totalAmount, totalAppRevenue),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.download_rounded, color: AppColors.beige, size: 14),
                      SizedBox(width: 4),
                      CustomText(
                        "Export",
                        color: AppColors.beige,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          CustomText(
            "Period: $startStr - $endStr",
            color: AppColors.primaryColor.withOpacity(0.7),
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
          const Divider(color: AppColors.primaryColor, height: 20, thickness: 1.5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _reportItem("New Registrations", "$newRegistrations"),
              _reportItem("Active (with bookings)", "$activeUsers"),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _reportItem("Total Bookings", "$totalBookingsCount"),
              _reportItem(
                role == 'Smart User' ? "Total Spent" : "Total Earnings",
                "Rs. ${totalAmount.toStringAsFixed(2)}",
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _reportItem(
                role == 'Smart User' ? "Total Customer App Revenue" : "Total Provider App Revenue",
                "Rs. ${totalAppRevenue.toStringAsFixed(2)}",
              ),
              const SizedBox(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBookingsReportCard(List<Map<String, dynamic>> bookingList) {
    final startStr = DateFormat('dd MMM yyyy').format(_bookingStartDate!);
    final endStr = DateFormat('dd MMM yyyy').format(_bookingEndDate!);

    int totalCount = bookingList.length;
    int completedCount = 0;
    int pendingCount = 0;
    int cancelledCount = 0;
    double totalVolume = 0.0;
    double totalCustomerFees = 0.0;
    double totalProviderFees = 0.0;
    double totalAppRevenue = 0.0;
    double totalProviderEarnings = 0.0;

    for (var b in bookingList) {
      final status = b['status'] ?? 'PENDING';
      if (status == 'COMPLETED') {
        completedCount++;

        // Try to read from numerical columns (schema v15+)
        double basePay = (b['base_payment'] as num?)?.toDouble() ?? 0.0;
        double clientFee = (b['client_fee'] as num?)?.toDouble() ?? 0.0;
        double providerFee = (b['provider_fee'] as num?)?.toDouble() ?? 0.0;

        // Fallback 1: parse from total_payment string when basePay is missing
        if (basePay == 0.0) {
          final totalPaymentStr = b['total_payment']?.toString() ?? '';
          final amountMatch = RegExp(r'Rs\.\s*([\d.]+)').firstMatch(totalPaymentStr);
          if (amountMatch != null) {
            final totalPaid = double.tryParse(amountMatch.group(1) ?? '0') ?? 0.0;
            // total paid by client = base + clientFee(5%), so base = total/1.05
            basePay = totalPaid / 1.05;
            clientFee = totalPaid - basePay;
            providerFee = basePay * 0.05;
          }
        }

        // Fallback 2: basePay exists but fee columns were not saved (pre-fee schema)
        // Calculate expected 5% fees from base pay
        if (basePay > 0.0 && clientFee == 0.0) {
          clientFee = basePay * 0.05;
        }
        if (basePay > 0.0 && providerFee == 0.0) {
          providerFee = basePay * 0.05;
        }

        final providerNet = basePay - providerFee;
        final appRevenue = clientFee + providerFee;

        totalVolume += basePay + clientFee;
        totalCustomerFees += clientFee;
        totalProviderFees += providerFee;
        totalProviderEarnings += providerNet;
        totalAppRevenue += appRevenue;
      } else if (status == 'CANCELLED') {
        cancelledCount++;
      } else {
        pendingCount++;
      }
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.beige,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.primaryColor, width: 2),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.assessment_rounded, color: AppColors.primaryColor, size: 22),
                  const SizedBox(width: 8),
                  CustomText(
                    "Bookings Report Summary",
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ],
              ),
              InkWell(
                onTap: () => _exportAndShowBookingsReport(
                  bookingList,
                  startStr,
                  endStr,
                  totalCount,
                  completedCount,
                  pendingCount,
                  cancelledCount,
                  totalVolume,
                  totalCustomerFees,
                  totalProviderFees,
                  totalAppRevenue,
                  totalProviderEarnings,
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.download_rounded, color: AppColors.beige, size: 14),
                      SizedBox(width: 4),
                      CustomText(
                        "Export",
                        color: AppColors.beige,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          CustomText(
            "Period: $startStr - $endStr",
            color: AppColors.primaryColor.withOpacity(0.7),
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
          const Divider(color: AppColors.primaryColor, height: 20, thickness: 1.5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _reportItem("Total Bookings", "$totalCount"),
              _reportItem("Completed", "$completedCount"),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _reportItem("Pending / Active", "$pendingCount"),
              _reportItem("Cancelled", "$cancelledCount"),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _reportItem("Total Volume (Paid by Customers)", "Rs. ${totalVolume.toStringAsFixed(2)}"),
              _reportItem("Net Provider Earnings", "Rs. ${totalProviderEarnings.toStringAsFixed(2)}"),
            ],
          ),
          const SizedBox(height: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _reportItem("Total App Revenue (Client 5% + Provider 5%)", "Rs. ${totalAppRevenue.toStringAsFixed(2)}"),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      "  • Customer Platform Fees (5%): Rs. ${totalCustomerFees.toStringAsFixed(2)}",
                      color: AppColors.primaryColor.withOpacity(0.8),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                    const SizedBox(height: 4),
                    CustomText(
                      "  • Provider Platform Fees (5%): Rs. ${totalProviderFees.toStringAsFixed(2)}",
                      color: AppColors.primaryColor.withOpacity(0.8),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<Uint8List> _generateUserReportPdf(
    String role,
    List<Map<String, dynamic>> userList,
    String startStr,
    String endStr,
    int newRegistrations,
    int activeUsers,
    int totalBookingsCount,
    double totalAmount,
    double totalAppRevenue,
  ) async {
    final pdf = pw.Document();
    
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return [
            pw.Header(
              level: 0,
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    "SMART WORKERS",
                    style: pw.TextStyle(
                      fontSize: 24,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColor.fromHex("#6B4F3A"),
                    ),
                  ),
                  pw.Text(
                    "REGISTRATION REPORT - ${role == 'Smart User' ? 'CLIENTS' : 'WORKERS'}",
                    style: pw.TextStyle(
                      fontSize: 14,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.grey700,
                    ),
                  ),
                  pw.Divider(thickness: 2, color: PdfColor.fromHex("#6B4F3A")),
                ],
              ),
            ),
            pw.SizedBox(height: 15),
            pw.Text("Period: $startStr - $endStr", style: const pw.TextStyle(fontSize: 12)),
            pw.Text("Generated: ${DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now())}", style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey600)),
            pw.SizedBox(height: 20),
            
            pw.Text("Summary Metrics", style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 8),
            pw.Table(
              border: pw.TableBorder.all(color: PdfColors.grey300),
              children: [
                pw.TableRow(
                  decoration: pw.BoxDecoration(color: PdfColor.fromHex("#F5EBE6")),
                  children: [
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Metric", style: pw.TextStyle(fontWeight: pw.FontWeight.bold))),
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Value", style: pw.TextStyle(fontWeight: pw.FontWeight.bold))),
                  ],
                ),
                pw.TableRow(
                  children: [
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("New Registrations")),
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("$newRegistrations")),
                  ],
                ),
                pw.TableRow(
                  children: [
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Active Accounts (with bookings)")),
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("$activeUsers")),
                  ],
                ),
                pw.TableRow(
                  children: [
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Total Bookings")),
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("$totalBookingsCount")),
                  ],
                ),
                pw.TableRow(
                  children: [
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text(role == 'Smart User' ? "Total Spent Volume" : "Total Earnings Volume")),
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Rs. ${totalAmount.toStringAsFixed(2)}")),
                  ],
                ),
                pw.TableRow(
                  children: [
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text(role == 'Smart User' ? "Total Customer App Revenue" : "Total Provider App Revenue")),
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Rs. ${totalAppRevenue.toStringAsFixed(2)}")),
                  ],
                ),
              ],
            ),
            pw.SizedBox(height: 25),
            
            pw.Text("Registered Accounts Details", style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 8),
            pw.Table(
              border: pw.TableBorder.all(color: PdfColors.grey300),
              children: [
                pw.TableRow(
                  decoration: pw.BoxDecoration(color: PdfColor.fromHex("#F5EBE6")),
                  children: [
                    pw.Padding(padding: const pw.EdgeInsets.all(6), child: pw.Text("#", style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10))),
                    pw.Padding(padding: const pw.EdgeInsets.all(6), child: pw.Text("Name", style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10))),
                    pw.Padding(padding: const pw.EdgeInsets.all(6), child: pw.Text("Phone", style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10))),
                    pw.Padding(padding: const pw.EdgeInsets.all(6), child: pw.Text("Email", style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10))),
                    pw.Padding(padding: const pw.EdgeInsets.all(6), child: pw.Text("Registration Date", style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10))),
                  ],
                ),
                ...List.generate(userList.length, (index) {
                  final u = userList[index];
                  return pw.TableRow(
                    children: [
                      pw.Padding(padding: const pw.EdgeInsets.all(6), child: pw.Text("${index + 1}", style: const pw.TextStyle(fontSize: 9))),
                      pw.Padding(padding: const pw.EdgeInsets.all(6), child: pw.Text(u['name'] ?? 'No Name', style: const pw.TextStyle(fontSize: 9))),
                      pw.Padding(padding: const pw.EdgeInsets.all(6), child: pw.Text(u['phone'] ?? 'No Phone', style: const pw.TextStyle(fontSize: 9))),
                      pw.Padding(padding: const pw.EdgeInsets.all(6), child: pw.Text(u['email'] ?? 'No Email', style: const pw.TextStyle(fontSize: 9))),
                      pw.Padding(padding: const pw.EdgeInsets.all(6), child: pw.Text(u['created_at'] ?? 'Not Specified', style: const pw.TextStyle(fontSize: 9))),
                    ],
                  );
                }),
              ],
            ),
          ];
        },
      ),
    );

    return await pdf.save();
  }

  Future<Uint8List> _generateBookingsReportPdf(
    List<Map<String, dynamic>> bookingList,
    String startStr,
    String endStr,
    int totalCount,
    int completedCount,
    int pendingCount,
    int cancelledCount,
    double totalVolume,
    double totalCustomerFees,
    double totalProviderFees,
    double totalAppRevenue,
    double totalProviderEarnings,
  ) async {
    final pdf = pw.Document();
    
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return [
            pw.Header(
              level: 0,
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    "SMART WORKERS",
                    style: pw.TextStyle(
                      fontSize: 24,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColor.fromHex("#6B4F3A"),
                    ),
                  ),
                  pw.Text(
                    "BOOKINGS REPORT",
                    style: pw.TextStyle(
                      fontSize: 14,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.grey700,
                    ),
                  ),
                  pw.Divider(thickness: 2, color: PdfColor.fromHex("#6B4F3A")),
                ],
              ),
            ),
            pw.SizedBox(height: 15),
            pw.Text("Period: $startStr - $endStr", style: const pw.TextStyle(fontSize: 12)),
            pw.Text("Generated: ${DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now())}", style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey600)),
            pw.SizedBox(height: 20),
            
            pw.Text("Summary Metrics", style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 8),
            pw.Table(
              border: pw.TableBorder.all(color: PdfColors.grey300),
              children: [
                pw.TableRow(
                  decoration: pw.BoxDecoration(color: PdfColor.fromHex("#F5EBE6")),
                  children: [
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Metric", style: pw.TextStyle(fontWeight: pw.FontWeight.bold))),
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Value", style: pw.TextStyle(fontWeight: pw.FontWeight.bold))),
                  ],
                ),
                pw.TableRow(
                  children: [
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Total Bookings")),
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("$totalCount")),
                  ],
                ),
                pw.TableRow(
                  children: [
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Completed")),
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("$completedCount")),
                  ],
                ),
                pw.TableRow(
                  children: [
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Pending / Active")),
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("$pendingCount")),
                  ],
                ),
                pw.TableRow(
                  children: [
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Cancelled")),
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("$cancelledCount")),
                  ],
                ),
                pw.TableRow(
                  children: [
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Total Volume (Paid by Customers)")),
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Rs. ${totalVolume.toStringAsFixed(2)}")),
                  ],
                ),
                pw.TableRow(
                  children: [
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Net Provider Earnings")),
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Rs. ${totalProviderEarnings.toStringAsFixed(2)}")),
                  ],
                ),
                pw.TableRow(
                  children: [
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Total App Revenue (10%)")),
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Rs. ${totalAppRevenue.toStringAsFixed(2)}")),
                  ],
                ),
                pw.TableRow(
                  children: [
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text(" - Customer Platform Fees (5%)")),
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Rs. ${totalCustomerFees.toStringAsFixed(2)}")),
                  ],
                ),
                pw.TableRow(
                  children: [
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text(" - Provider Platform Fees (5%)")),
                    pw.Padding(padding: const pw.EdgeInsets.all(8), child: pw.Text("Rs. ${totalProviderFees.toStringAsFixed(2)}")),
                  ],
                ),
              ],
            ),
            pw.SizedBox(height: 25),
            
            pw.Text("Booking Details Logs", style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 8),
            pw.Table(
              border: pw.TableBorder.all(color: PdfColors.grey300),
              children: [
                pw.TableRow(
                  decoration: pw.BoxDecoration(color: PdfColor.fromHex("#F5EBE6")),
                  children: [
                    pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text("#", style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 8))),
                    pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text("Service", style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 8))),
                    pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text("Client", style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 8))),
                    pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text("Worker", style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 8))),
                    pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text("Schedule", style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 8))),
                    pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text("Payment", style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 8))),
                    pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text("Status", style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  ],
                ),
                ...List.generate(bookingList.length, (index) {
                  final b = bookingList[index];
                  return pw.TableRow(
                    children: [
                      pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text("${index + 1}", style: const pw.TextStyle(fontSize: 7))),
                      pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text(b['service_name'] ?? 'General Service', style: const pw.TextStyle(fontSize: 7))),
                      pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text(b['customer_real_name'] ?? b['customer_name'] ?? 'No Client', style: const pw.TextStyle(fontSize: 7))),
                      pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text(b['worker_real_name'] ?? 'No Worker', style: const pw.TextStyle(fontSize: 7))),
                      pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text("${b['booking_date']} ${b['booking_time']}", style: const pw.TextStyle(fontSize: 7))),
                      pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text(b['total_payment'] ?? 'Rs. 0', style: const pw.TextStyle(fontSize: 7))),
                      pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text(b['status'] ?? 'PENDING', style: const pw.TextStyle(fontSize: 7))),
                    ],
                  );
                }),
              ],
            ),
          ];
        },
      ),
    );

    return await pdf.save();
  }

  void _exportAndShowBookingsReport(
    List<Map<String, dynamic>> bookingList,
    String startStr,
    String endStr,
    int totalCount,
    int completedCount,
    int pendingCount,
    int cancelledCount,
    double totalVolume,
    double totalCustomerFees,
    double totalProviderFees,
    double totalAppRevenue,
    double totalProviderEarnings,
  ) async {
    final buffer = StringBuffer();
    buffer.writeln("==================================================");
    buffer.writeln("        SMART WORKERS BOOKINGS REPORT             ");
    buffer.writeln("==================================================");
    buffer.writeln("Period: $startStr - $endStr");
    buffer.writeln("Export Date: ${DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now())}");
    buffer.writeln("--------------------------------------------------");
    buffer.writeln("SUMMARY METRICS:");
    buffer.writeln("- Total Bookings: $totalCount");
    buffer.writeln("- Completed: $completedCount");
    buffer.writeln("- Pending / Active: $pendingCount");
    buffer.writeln("- Cancelled: $cancelledCount");
    buffer.writeln("- Total Volume (Paid by Customers): Rs. ${totalVolume.toStringAsFixed(2)}");
    buffer.writeln("- Net Provider Earnings: Rs. ${totalProviderEarnings.toStringAsFixed(2)}");
    buffer.writeln("- Total App Revenue (10%): Rs. ${totalAppRevenue.toStringAsFixed(2)}");
    buffer.writeln("  - Customer Platform Fees (5%): Rs. ${totalCustomerFees.toStringAsFixed(2)}");
    buffer.writeln("  - Provider Platform Fees (5%): Rs. ${totalProviderFees.toStringAsFixed(2)}");
    buffer.writeln("--------------------------------------------------");
    buffer.writeln("BOOKING TRANSCRIPT DETAILS:");
    buffer.writeln("--------------------------------------------------");

    int index = 1;
    for (var b in bookingList) {
      final service = b['service_name'] ?? 'General Service';
      final client = b['customer_real_name'] ?? b['customer_name'] ?? 'No Client';
      final worker = b['worker_real_name'] ?? 'No Worker';
      final date = b['booking_date'] ?? 'No Date';
      final time = b['booking_time'] ?? 'No Time';
      final payment = b['total_payment'] ?? 'Rs. 0';
      final status = b['status'] ?? 'PENDING';

      buffer.writeln("$index. Service: $service [Status: $status]");
      buffer.writeln("   Client: $client");
      buffer.writeln("   Worker: $worker");
      buffer.writeln("   Schedule: $date at $time");
      buffer.writeln("   Payment Info: $payment");
      buffer.writeln("--------------------------------------------------");
      index++;
    }

    final reportText = buffer.toString();
    await Clipboard.setData(ClipboardData(text: reportText));

    String filePathMsg = "";
    try {
      final file = File('/sdcard/Download/smart_workers_bookings_report.txt');
      await file.writeAsString(reportText);
      filePathMsg = "\n\nReport saved to: /sdcard/Download/smart_workers_bookings_report.txt";
    } catch (_) {}

    Uint8List? pdfBytes;
    String pdfStatusMsg = "";
    try {
      pdfBytes = await _generateBookingsReportPdf(
        bookingList,
        startStr,
        endStr,
        totalCount,
        completedCount,
        pendingCount,
        cancelledCount,
        totalVolume,
        totalCustomerFees,
        totalProviderFees,
        totalAppRevenue,
        totalProviderEarnings,
      );
      final pdfFile = File('/sdcard/Download/smart_workers_bookings_report.pdf');
      await pdfFile.writeAsBytes(pdfBytes);
      pdfStatusMsg = "\n\nPDF downloaded to: /sdcard/Download/smart_workers_bookings_report.pdf";
    } catch (e) {
      pdfStatusMsg = "\n\nFailed to download PDF: $e";
    }

    if (!mounted) return;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.beige,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: AppColors.primaryColor, width: 2),
          ),
          title: Row(
            children: [
              Icon(Icons.assignment_turned_in_rounded, color: AppColors.primaryColor),
              const SizedBox(width: 8),
              const CustomText("Report Exported", fontWeight: FontWeight.bold, fontSize: 18),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  "The report has been copied to your clipboard!$filePathMsg$pdfStatusMsg",
                  color: AppColors.primaryColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                const SizedBox(height: 15),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.primaryColor.withOpacity(0.2)),
                  ),
                  child: CustomText(
                    reportText,
                    color: AppColors.primaryColor,
                    fontSize: 11,
                    fontFamily: "monospace",
                  ),
                ),
              ],
            ),
          ),
          actions: [
            if (pdfBytes != null)
              TextButton.icon(
                style: TextButton.styleFrom(foregroundColor: AppColors.primaryColor),
                onPressed: () async {
                  try {
                    await Printing.sharePdf(
                      bytes: pdfBytes!,
                      filename: 'smart_workers_bookings_report.pdf',
                    );
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Failed to share PDF: $e")),
                    );
                  }
                },
                icon: const Icon(Icons.share_rounded),
                label: const CustomText("Share/Open PDF", fontWeight: FontWeight.bold),
              ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () => Navigator.pop(context),
              child: const CustomText("Done", color: AppColors.beige, fontWeight: FontWeight.bold),
            ),
          ],
        );
      },
    );
  }

  void _exportAndShowReport(
    String role,
    List<Map<String, dynamic>> userList,
    String startStr,
    String endStr,
    int newRegistrations,
    int activeUsers,
    int totalBookingsCount,
    double totalAmount,
    double totalAppRevenue,
  ) async {
    final buffer = StringBuffer();
    buffer.writeln("==================================================");
    buffer.writeln("        SMART WORKERS REGISTRATION REPORT         ");
    buffer.writeln("==================================================");
    buffer.writeln("Report Type: ${role == 'Smart User' ? 'Client' : 'Worker'} Accounts");
    buffer.writeln("Period: $startStr - $endStr");
    buffer.writeln("Export Date: ${DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now())}");
    buffer.writeln("--------------------------------------------------");
    buffer.writeln("SUMMARY METRICS:");
    buffer.writeln("- New Registrations: $newRegistrations");
    buffer.writeln("- Active (with bookings): $activeUsers");
    buffer.writeln("- Total Bookings: $totalBookingsCount");
    buffer.writeln("- Financial Volume: Rs. ${totalAmount.toStringAsFixed(2)}");
    buffer.writeln(role == 'Smart User' 
        ? "- Total Customer App Revenue: Rs. ${totalAppRevenue.toStringAsFixed(2)}"
        : "- Total Provider App Revenue: Rs. ${totalAppRevenue.toStringAsFixed(2)}");
    buffer.writeln("--------------------------------------------------");
    buffer.writeln("REGISTERED ACCOUNT DETAILS:");
    buffer.writeln("--------------------------------------------------");
    
    int index = 1;
    for (var u in userList) {
      final name = u['name'] ?? 'No Name';
      final phone = u['phone'] ?? 'No Phone';
      final email = u['email'] ?? 'No Email';
      final createdAt = u['created_at'] ?? 'Not Specified';
      
      buffer.writeln("$index. Name: $name");
      buffer.writeln("   Phone: $phone");
      buffer.writeln("   Email: $email");
      buffer.writeln("   Registration Date: $createdAt");
      buffer.writeln("--------------------------------------------------");
      index++;
    }
    
    final reportText = buffer.toString();
    
    await Clipboard.setData(ClipboardData(text: reportText));

    String filePathMsg = "";
    try {
      final file = File('/sdcard/Download/smart_workers_${role == 'Smart User' ? 'clients' : 'workers'}_report.txt');
      await file.writeAsString(reportText);
      filePathMsg = "\n\nReport saved to: /sdcard/Download/smart_workers_${role == 'Smart User' ? 'clients' : 'workers'}_report.txt";
    } catch (e) {
      filePathMsg = "";
    }

    Uint8List? pdfBytes;
    String pdfStatusMsg = "";
    try {
      pdfBytes = await _generateUserReportPdf(
        role,
        userList,
        startStr,
        endStr,
        newRegistrations,
        activeUsers,
        totalBookingsCount,
        totalAmount,
        totalAppRevenue,
      );
      final pdfFile = File('/sdcard/Download/smart_workers_${role == 'Smart User' ? 'clients' : 'workers'}_report.pdf');
      await pdfFile.writeAsBytes(pdfBytes);
      pdfStatusMsg = "\n\nPDF downloaded to: /sdcard/Download/smart_workers_${role == 'Smart User' ? 'clients' : 'workers'}_report.pdf";
    } catch (e) {
      pdfStatusMsg = "\n\nFailed to download PDF: $e";
    }

    if (!mounted) return;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.beige,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: AppColors.primaryColor, width: 2),
          ),
          title: Row(
            children: [
              Icon(Icons.assignment_turned_in_rounded, color: AppColors.primaryColor),
              const SizedBox(width: 8),
              const CustomText("Report Exported", fontWeight: FontWeight.bold, fontSize: 18),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  "The report has been copied to your clipboard!$filePathMsg$pdfStatusMsg",
                  color: AppColors.primaryColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                const SizedBox(height: 15),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.primaryColor.withOpacity(0.2)),
                  ),
                  child: CustomText(
                    reportText,
                    color: AppColors.primaryColor,
                    fontSize: 11,
                    fontFamily: "monospace",
                  ),
                ),
              ],
            ),
          ),
          actions: [
            if (pdfBytes != null)
              TextButton.icon(
                style: TextButton.styleFrom(foregroundColor: AppColors.primaryColor),
                onPressed: () async {
                  try {
                    await Printing.sharePdf(
                      bytes: pdfBytes!,
                      filename: 'smart_workers_${role == 'Smart User' ? 'clients' : 'workers'}_report.pdf',
                    );
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Failed to share PDF: $e")),
                    );
                  }
                },
                icon: const Icon(Icons.share_rounded),
                label: const CustomText("Share/Open PDF", fontWeight: FontWeight.bold),
              ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () => Navigator.pop(context),
              child: const CustomText("Done", color: AppColors.beige, fontWeight: FontWeight.bold),
            ),
          ],
        );
      },
    );
  }



  Widget _reportItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(label, color: AppColors.primaryColor.withOpacity(0.7), fontSize: 12, fontWeight: FontWeight.w600),
        const SizedBox(height: 4),
        CustomText(value, color: AppColors.primaryColor, fontWeight: FontWeight.bold, fontSize: 16),
      ],
    );
  }

  Widget _buildClientsTab() {
    final clientsList = _filteredUsers.where((u) => u['role'] == 'Smart User').toList();
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _userSearchController,
                  decoration: InputDecoration(
                    hintText: "Search clients by name, phone, or email...",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: AppColors.beige,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: _clientStartDate != null ? AppColors.yellow : AppColors.beige,
                  foregroundColor: AppColors.darkBrown,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  padding: const EdgeInsets.all(12),
                ),
                icon: const Icon(Icons.date_range_rounded),
                onPressed: () => _selectDateRange(context, 'Smart User'),
              ),
            ],
          ),
        ),
        if (_clientStartDate != null && _clientEndDate != null) ...[
          Padding(
            padding: const EdgeInsets.only(left: 12.0, right: 12.0,bottom: 8.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Chip(
                backgroundColor: AppColors.yellow.withOpacity(0.2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: const BorderSide(color: AppColors.yellow),
                ),
                avatar: const Icon(Icons.calendar_month, size: 16, color: AppColors.darkBrown),
                label: CustomText(
                  "${DateFormat('dd MMM').format(_clientStartDate!)} - ${DateFormat('dd MMM').format(_clientEndDate!)}",
                  color: AppColors.darkBrown,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
                onDeleted: () => _clearDateFilter('Smart User'),
                deleteIcon: const Icon(Icons.close_rounded, size: 16, color: AppColors.darkBrown),
              ),
            ),
          ),
        ],
        if (_clientStartDate != null && _clientEndDate != null) ...[
          _buildFilteredReportCard('Smart User', clientsList),
        ],
        Expanded(
          child: clientsList.isEmpty
              ? Center(child: CustomText("No clients found.", color: AppColors.ash, fontSize: 16))
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: clientsList.length,
                  itemBuilder: (context, index) {
                    final u = clientsList[index];
                    final name = u['name'] ?? 'No Name';
                    final phone = u['phone'] ?? 'No Phone';
                    final email = u['email'] ?? 'No Email';
                    final avatar = u['profile_picture'] ?? 'default';

                    return Card(
                      color: AppColors.beige,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      child: ListTile(
                        leading: AvatarWidget(avatarType: avatar, size: 40, iconSize: 22),
                        title: CustomText(name, color: AppColors.primaryColor, fontWeight: FontWeight.bold, fontSize: 16),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(phone, color: AppColors.ash, fontSize: 12),
                            if (email.isNotEmpty) CustomText(email, color: AppColors.ash, fontSize: 12),
                            const SizedBox(height: 2),
                            CustomText(_getRegisteredDaysText(u['created_at']), color: AppColors.ash, fontSize: 11, fontWeight: FontWeight.bold),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.blue.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: CustomText(
                                'CLIENT',
                                color: Colors.blue,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              icon: const Icon(Icons.delete_forever_rounded, color: Colors.red),
                              onPressed: () => _deleteUser(u['id'], name),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildWorkersTab() {
    final workersList = _filteredUsers.where((u) => u['role'] == 'Smart Worker').toList();
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _userSearchController,
                  decoration: InputDecoration(
                    hintText: "Search workers by name, phone, or email...",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: AppColors.beige,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: _workerStartDate != null ? AppColors.yellow : AppColors.beige,
                  foregroundColor: AppColors.darkBrown,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  padding: const EdgeInsets.all(12),
                ),
                icon: const Icon(Icons.date_range_rounded),
                onPressed: () => _selectDateRange(context, 'Smart Worker'),
              ),
              const SizedBox(width: 8),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.yellow,
                  foregroundColor: AppColors.darkBrown,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(Icons.settings_suggest_rounded, size: 20),
                label: const Text("Services", style: TextStyle(fontWeight: FontWeight.bold)),
                onPressed: _showManageServicesBottomSheet,
              ),
            ],
          ),
        ),
        if (_workerStartDate != null && _workerEndDate != null) ...[
          Padding(
            padding: const EdgeInsets.only(left: 12.0,right: 12.0, bottom: 8.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Chip(
                backgroundColor: AppColors.yellow.withOpacity(0.2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: const BorderSide(color: AppColors.yellow),
                ),
                avatar: const Icon(Icons.calendar_month, size: 16, color: AppColors.darkBrown),
                label: CustomText(
                  "${DateFormat('dd MMM').format(_workerStartDate!)} - ${DateFormat('dd MMM').format(_workerEndDate!)}",
                  color: AppColors.darkBrown,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
                onDeleted: () => _clearDateFilter('Smart Worker'),
                deleteIcon: const Icon(Icons.close_rounded, size: 16, color: AppColors.darkBrown),
              ),
            ),
          ),
        ],
        if (_workerStartDate != null && _workerEndDate != null) ...[
          _buildFilteredReportCard('Smart Worker', workersList),
        ],
        Expanded(
          child: workersList.isEmpty
              ? Center(child: CustomText("No workers found.", color: AppColors.ash, fontSize: 16))
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: workersList.length,
                  itemBuilder: (context, index) {
                    final u = workersList[index];
                    final name = u['name'] ?? 'No Name';
                    final phone = u['phone'] ?? 'No Phone';
                    final avatar = u['profile_picture'] ?? 'default';
                    final isVerified = u['is_verified'] == 1;

                    return Card(
                      color: AppColors.beige,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      child: Theme(
                        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                        child: ExpansionTile(
                          leading: AvatarWidget(avatarType: avatar, size: 40, iconSize: 22),
                          title: CustomText(
                            name,
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(phone, color: AppColors.ash, fontSize: 12),
                              const SizedBox(height: 2),
                              CustomText(_getRegisteredDaysText(u['created_at']), color: AppColors.ash, fontSize: 11, fontWeight: FontWeight.bold),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: (isVerified ? Colors.green : Colors.grey).withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      isVerified ? Icons.check_circle_rounded : Icons.pending_actions_rounded,
                                      color: isVerified ? Colors.green : Colors.grey,
                                      size: 12,
                                    ),
                                    const SizedBox(width: 4),
                                    CustomText(
                                      isVerified ? 'VERIFIED' : 'PENDING',
                                      color: isVerified ? Colors.green : Colors.grey,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.orange.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: CustomText(
                                  'WORKER',
                                  color: Colors.orange,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 4),
                              IconButton(
                                icon: const Icon(Icons.delete_forever_rounded, color: Colors.red),
                                onPressed: () => _deleteUser(u['id'], name),
                              ),
                            ],
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Divider(),
                                  _buildWorkerDetailRow("ID Number", u['id_number'] ?? 'Not Provided'),
                                  _buildWorkerDetailRow("Location", u['location'] ?? 'Not Provided'),
                                  _buildWorkerDetailRow("Travel Radius", u['travel_radius'] ?? 'Not Provided'),
                                  _buildWorkerDetailRow("Bio", u['bio'] ?? 'No bio provided'),
                                  _buildWorkerDetailRow("Services", u['service_name'] ?? 'None registered'),
                                  _buildWorkerDetailRow("Experience", u['experience'] ?? 'N/A'),
                                  _buildWorkerDetailRow("Hourly Rate", u['hourly_rate'] ?? 'N/A'),
                                  _buildWorkerDetailRow("Rating", "${u['rating'] ?? 0.0} ★ (${u['reviews_count'] ?? 0} reviews)"),
                                  const SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      CustomText(
                                        isVerified ? "Verified Professional" : "Verification Pending",
                                        color: isVerified ? Colors.green : Colors.orange,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                      Switch(
                                        value: isVerified,
                                        activeColor: Colors.green,
                                        onChanged: (val) async {
                                          await DatabaseHelper.instance.updateWorkerVerification(u['id'], val ? 1 : 0);
                                          _loadAdminData();
                                          if (mounted) {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: Text(val ? "Worker $name has been verified!" : "Worker $name verification revoked."),
                                                backgroundColor: val ? Colors.green : Colors.orange,
                                              ),
                                            );
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                     );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildBookingsTab() {
    final list = _filteredBookings;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _bookingSearchController,
                  decoration: InputDecoration(
                    hintText: "Search bookings by service, client, worker...",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: AppColors.beige,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: _bookingStartDate != null ? AppColors.yellow : AppColors.beige,
                  foregroundColor: AppColors.darkBrown,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  padding: const EdgeInsets.all(12),
                ),
                icon: const Icon(Icons.date_range_rounded),
                onPressed: () => _selectDateRange(context, 'Booking'),
              ),
            ],
          ),
        ),
        if (_bookingStartDate != null && _bookingEndDate != null) ...[
          Padding(
            padding: const EdgeInsets.only(left: 12.0, right: 12.0, bottom: 8.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Chip(
                backgroundColor: AppColors.yellow.withOpacity(0.2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: const BorderSide(color: AppColors.yellow),
                ),
                avatar: const Icon(Icons.calendar_month, size: 16, color: AppColors.darkBrown),
                label: CustomText(
                  "${DateFormat('dd MMM').format(_bookingStartDate!)} - ${DateFormat('dd MMM').format(_bookingEndDate!)}",
                  color: AppColors.darkBrown,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
                onDeleted: () => _clearDateFilter('Booking'),
                deleteIcon: const Icon(Icons.close_rounded, size: 16, color: AppColors.darkBrown),
              ),
            ),
          ),
        ],
        if (_bookingStartDate != null && _bookingEndDate != null) ...[
          _buildBookingsReportCard(list),
        ],
        Expanded(
          child: list.isEmpty
              ? Center(child: CustomText("No matching bookings found.", color: AppColors.ash, fontSize: 16))
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final b = list[index];
                    final id = b['id'];
                    final service = b['service_name'] ?? 'General Service';
                    final client = b['customer_real_name'] ?? b['customer_name'] ?? 'No Client';
                    final worker = b['worker_real_name'] ?? 'No Worker';
                    final date = b['booking_date'] ?? 'No Date';
                    final time = b['booking_time'] ?? 'No Time';
                    final payment = b['total_payment'] ?? 'Rs. 0';
                    final status = b['status'] ?? 'PENDING';

                    Color statusColor = Colors.blue;
                    if (status == 'STARTED') statusColor = Colors.orange;
                    if (status == 'COMPLETED') statusColor = Colors.green;
                    if (status == 'CANCELLED') statusColor = Colors.red;

                    return Card(
                      color: AppColors.beige,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: CustomText(
                                    service, 
                                    color: AppColors.primaryColor, 
                                    fontWeight: FontWeight.bold, 
                                    fontSize: 18,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: statusColor),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: CustomText(status, color: statusColor, fontSize: 11, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: CustomText(
                                    "Client: $client", 
                                    color: AppColors.primaryColor, 
                                    fontSize: 13, 
                                    fontWeight: FontWeight.w500,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: CustomText(
                                    "Worker: $worker", 
                                    color: AppColors.primaryColor, 
                                    fontSize: 13, 
                                    fontWeight: FontWeight.w500,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.end,
                                  ),
                                ),
                              ],
                            ),
                            const Divider(),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.calendar_today_rounded, size: 14, color: AppColors.ash),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: CustomText(
                                    "$date ($time)", 
                                    color: AppColors.ash, 
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CustomText(
                                  "Total Payment", 
                                  color: AppColors.ash, 
                                  fontSize: 12,
                                ),
                                CustomText(
                                  payment, 
                                  color: AppColors.primaryColor, 
                                  fontSize: 14, 
                                  fontWeight: FontWeight.bold,
                                ),
                              ],
                            ),
                            if (status != 'COMPLETED' && status != 'CANCELLED') ...[
                              const SizedBox(height: 8),
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton.icon(
                                  style: TextButton.styleFrom(foregroundColor: Colors.red),
                                  icon: const Icon(Icons.cancel_rounded, size: 16),
                                  label: const Text("Force Cancel"),
                                  onPressed: () => _cancelBooking(id),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  void _loadSupportDeskData() async {
    if (!mounted) return;
    setState(() {
      _isLoadingSupport = true;
    });

    try {
      final db = await DatabaseHelper.instance.database;
      // Get all messages involving support (-99 or -100)
      final List<Map<String, dynamic>> messages = await db.query(
        'messages',
        where: 'sender_id = -99 OR sender_id = -100 OR receiver_id = -99 OR receiver_id = -100',
        orderBy: 'timestamp DESC',
      );

      // Group by client/worker user ID
      final Map<int, Map<String, dynamic>> threads = {};
      for (var m in messages) {
        int senderId = m['sender_id'];
        int receiverId = m['receiver_id'];
        int userId = (senderId == -99 || senderId == -100) ? receiverId : senderId;
        int supportId = (senderId == -99 || senderId == -100) ? senderId : receiverId;

        if (!threads.containsKey(userId)) {
          threads[userId] = {
            'user_id': userId,
            'support_id': supportId,
            'last_message': m['content'],
            'timestamp': m['timestamp'],
            'unread_count': 0,
          };
        }

        // If message was sent *to* support and is unread
        if (receiverId == supportId && m['is_read'] == 0) {
          threads[userId]!['unread_count'] = (threads[userId]!['unread_count'] as int) + 1;
        }
      }

      // Fetch user details (Name, Role) for each thread
      List<Map<String, dynamic>> result = [];
      for (var userId in threads.keys) {
        final user = await DatabaseHelper.instance.getUserById(userId);
        if (user != null) {
          final thread = Map<String, dynamic>.from(threads[userId]!);
          thread['user_name'] = user['name'] ?? 'User $userId';
          thread['user_role'] = user['role'] ?? 'Smart User';
          thread['profile_picture'] = user['profile_picture'] ?? 'default';
          result.add(thread);
        }
      }

      // Sort by timestamp desc
      result.sort((a, b) {
        final tA = int.tryParse(a['timestamp'].toString()) ?? 0;
        final tB = int.tryParse(b['timestamp'].toString()) ?? 0;
        return tB.compareTo(tA);
      });

      if (mounted) {
        setState(() {
          _supportThreads = result;
          _isLoadingSupport = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoadingSupport = false;
        });
      }
    }
  }

  Widget _buildChatsTab() {
    return Column(
      children: [
        // Premium Segment Selector
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AppColors.darkBrown,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.yellow.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _chatViewMode = 'Support';
                      });
                      _loadSupportDeskData();
                    },
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: _chatViewMode == 'Support' ? AppColors.yellow : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.contact_support_rounded,
                            size: 16,
                            color: _chatViewMode == 'Support' ? AppColors.darkBrown : AppColors.beige,
                          ),
                          const SizedBox(width: 8),
                          CustomText(
                            "Support Inbox",
                            color: _chatViewMode == 'Support' ? AppColors.darkBrown : AppColors.beige,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _chatViewMode = 'Audit';
                      });
                      _loadPlatformChats();
                    },
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: _chatViewMode == 'Audit' ? AppColors.yellow : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.visibility_rounded,
                            size: 16,
                            color: _chatViewMode == 'Audit' ? AppColors.darkBrown : AppColors.beige,
                          ),
                          const SizedBox(width: 8),
                          CustomText(
                            "Platform Chats",
                            color: _chatViewMode == 'Audit' ? AppColors.darkBrown : AppColors.beige,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Content
        Expanded(
          child: _chatViewMode == 'Support'
              ? _buildSupportDeskView()
              : _buildPlatformChatsView(),
        ),
      ],
    );
  }

  void _loadPlatformChats() async {
    if (!mounted) return;
    setState(() {
      _isLoadingPlatform = true;
    });

    try {
      final db = await DatabaseHelper.instance.database;
      // Get all customer-worker messages (exclude support IDs -99 and -100)
      final List<Map<String, dynamic>> messages = await db.query(
        'messages',
        where: 'sender_id != -99 AND sender_id != -100 AND receiver_id != -99 AND receiver_id != -100',
        orderBy: 'timestamp DESC',
      );

      // Group by user pair
      final Map<String, Map<String, dynamic>> threads = {};
      for (var m in messages) {
        int sId = m['sender_id'];
        int rId = m['receiver_id'];
        final key = sId < rId ? '${sId}_${rId}' : '${rId}_${sId}';

        if (!threads.containsKey(key)) {
          threads[key] = {
            'user1_id': sId,
            'user2_id': rId,
            'last_message': m['content'],
            'timestamp': m['timestamp'],
          };
        }
      }

      // Fetch names
      List<Map<String, dynamic>> result = [];
      for (var key in threads.keys) {
        final thread = Map<String, dynamic>.from(threads[key]!);
        final u1 = await DatabaseHelper.instance.getUserById(thread['user1_id']);
        final u2 = await DatabaseHelper.instance.getUserById(thread['user2_id']);
        
        if (u1 != null && u2 != null) {
          thread['u1_name'] = u1['name'] ?? 'User ${thread['user1_id']}';
          thread['u1_role'] = u1['role'] ?? 'Smart User';
          thread['u2_name'] = u2['name'] ?? 'User ${thread['user2_id']}';
          thread['u2_role'] = u2['role'] ?? 'Smart Worker';
          
          result.add(thread);
        }
      }

      result.sort((a, b) {
        final tA = int.tryParse(a['timestamp'].toString()) ?? 0;
        final tB = int.tryParse(b['timestamp'].toString()) ?? 0;
        return tB.compareTo(tA);
      });

      if (mounted) {
        setState(() {
          _platformThreads = result;
          _isLoadingPlatform = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoadingPlatform = false;
        });
      }
    }
  }

  Widget _buildPlatformChatsView() {
    if (_isLoadingPlatform) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_platformThreads.isEmpty) {
      return Center(
        child: CustomText(
          "No platform conversations found.",
          color: AppColors.ash,
          fontSize: 16,
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      itemCount: _platformThreads.length,
      itemBuilder: (context, index) {
        final thread = _platformThreads[index];
        final u1Name = thread['u1_name'];
        final u2Name = thread['u2_name'];
        final lastMsg = thread['last_message'] ?? '';
        final ts = thread['timestamp'] ?? 0;
        final timeStr = DateFormat('dd MMM hh:mm a').format(DateTime.fromMillisecondsSinceEpoch(ts));

        return Card(
          color: AppColors.beige,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AdminChatMonitorScreen(
                    user1Id: thread['user1_id'],
                    user1Name: u1Name,
                    user2Id: thread['user2_id'],
                    user2Name: u2Name,
                  ),
                ),
              );
            },
            leading: CircleAvatar(
              backgroundColor: AppColors.primaryColor.withOpacity(0.1),
              child: const Icon(
                Icons.chat_bubble_outline_rounded,
                color: AppColors.primaryColor,
              ),
            ),
            title: RichText(
              overflow: TextOverflow.ellipsis,
              text: TextSpan(
                children: [
                  TextSpan(text: u1Name, style: TextStyle(color: AppColors.primaryColor, fontWeight: FontWeight.bold, fontSize: 14)),
                  TextSpan(text: " ➔ ", style: TextStyle(color: AppColors.ash, fontSize: 14)),
                  TextSpan(text: u2Name, style: TextStyle(color: AppColors.primaryColor, fontWeight: FontWeight.bold, fontSize: 14)),
                ],
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(
                  lastMsg,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AppColors.ash, fontSize: 13),
                ),
                const SizedBox(height: 2),
                CustomText(timeStr, color: AppColors.ash, fontSize: 11),
              ],
            ),
            trailing: const Icon(Icons.monitor_heart_rounded, color: AppColors.ash, size: 18),
          ),
        );
      },
    );
  }

  Widget _buildSupportDeskView() {
    if (_isLoadingSupport) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_supportThreads.isEmpty) {
      return Center(
        child: CustomText(
          "No support tickets found.",
          color: AppColors.ash,
          fontSize: 16,
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      itemCount: _supportThreads.length,
      itemBuilder: (context, index) {
        final thread = _supportThreads[index];
        final userName = thread['user_name'];
        final lastMsg = thread['last_message'] ?? '';
        final role = thread['user_role'] ?? 'Smart User';
        final unreadCount = thread['unread_count'] as int;
        final ts = thread['timestamp'] ?? 0;
        final timeStr = DateFormat('hh:mm a').format(DateTime.fromMillisecondsSinceEpoch(ts));

        return Card(
          color: AppColors.beige,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: ListTile(
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AdminSupportChatScreen(
                    userId: thread['user_id'],
                    userName: userName,
                    supportId: thread['support_id'],
                    userRole: role,
                  ),
                ),
              );
              _loadSupportDeskData();
            },
            leading: CircleAvatar(
              backgroundColor: AppColors.primaryColor.withOpacity(0.1),
              child: Icon(
                role == 'Smart Worker' ? Icons.construction_rounded : Icons.person_rounded,
                color: AppColors.primaryColor,
              ),
            ),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: CustomText(
                    userName,
                    color: AppColors.primaryColor,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: role == 'Smart Worker' ? Colors.orange.shade100 : Colors.blue.shade100,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: CustomText(
                    role == 'Smart Worker' ? "Worker" : "User",
                    color: role == 'Smart Worker' ? Colors.orange.shade900 : Colors.blue.shade900,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            subtitle: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    lastMsg,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: unreadCount > 0 ? AppColors.primaryColor : AppColors.ash,
                      fontWeight: unreadCount > 0 ? FontWeight.bold : FontWeight.normal,
                      fontSize: 13,
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                CustomText(
                  timeStr,
                  color: AppColors.ash,
                  fontSize: 11,
                ),
              ],
            ),
            trailing: unreadCount > 0
                ? Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: CustomText(
                      '$unreadCount',
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                : const Icon(Icons.arrow_forward_ios_rounded, size: 14),
          ),
        );
      },
    );
  }
}

class AdminChatMonitorScreen extends StatefulWidget {
  final int user1Id;
  final String user1Name;
  final int user2Id;
  final String user2Name;

  const AdminChatMonitorScreen({
    required this.user1Id,
    required this.user1Name,
    required this.user2Id,
    required this.user2Name,
    super.key,
  });

  @override
  State<AdminChatMonitorScreen> createState() => _AdminChatMonitorScreenState();
}

class _AdminChatMonitorScreenState extends State<AdminChatMonitorScreen> {
  List<Map<String, dynamic>> _messages = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  void _loadMessages() async {
    try {
      final db = await DatabaseHelper.instance.database;
      final List<Map<String, dynamic>> list = await db.query(
        'messages',
        where: '(sender_id = ? AND receiver_id = ?) OR (sender_id = ? AND receiver_id = ?)',
        whereArgs: [widget.user1Id, widget.user2Id, widget.user2Id, widget.user1Id],
        orderBy: 'timestamp ASC',
      );

      setState(() {
        _messages = list;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      appBar: AppBar(
        title: CustomText(
          "Monitor: ${widget.user1Name} & ${widget.user2Name}",
          color: AppColors.yellow,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.yellow),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Info banner indicating this is a read-only monitoring view
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  color: AppColors.yellow.withOpacity(0.2),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.security_rounded, color: AppColors.yellow, size: 16),
                      const SizedBox(width: 8),
                      CustomText(
                        "Audit View: Chat history is read-only.",
                        color: AppColors.yellow,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.beige,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                    ),
                    child: _messages.isEmpty
                        ? Center(child: CustomText("No messages in this chat.", color: AppColors.ash, fontSize: 16))
                        : ListView.builder(
                            padding: const EdgeInsets.all(15),
                            itemCount: _messages.length,
                            itemBuilder: (context, index) {
                              final m = _messages[index];
                              final isU1 = m['sender_id'] == widget.user1Id;
                              final senderName = isU1 ? widget.user1Name : widget.user2Name;
                              final content = m['content'] ?? '';
                              final ts = m['timestamp'] ?? 0;
                              final timeStr = DateFormat('hh:mm a').format(DateTime.fromMillisecondsSinceEpoch(ts));

                              return Align(
                                alignment: isU1 ? Alignment.centerLeft : Alignment.centerRight,
                                child: Container(
                                  margin: const EdgeInsets.symmetric(vertical: 4),
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: isU1 
                                        ? AppColors.primaryColor.withOpacity(0.1) 
                                        : AppColors.primaryColor,
                                    borderRadius: BorderRadius.only(
                                      topLeft: const Radius.circular(16),
                                      topRight: const Radius.circular(16),
                                      bottomLeft: Radius.circular(isU1 ? 0 : 16),
                                      bottomRight: Radius.circular(isU1 ? 16 : 0),
                                    ),
                                  ),
                                  constraints: BoxConstraints(
                                    maxWidth: MediaQuery.of(context).size.width * 0.75,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        senderName,
                                        color: isU1 ? AppColors.primaryColor : AppColors.yellow,
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      const SizedBox(height: 4),
                                      CustomText(
                                        content,
                                        color: isU1 ? AppColors.primaryColor : AppColors.beige,
                                        fontSize: 14,
                                      ),
                                      const SizedBox(height: 2),
                                      Align(
                                        alignment: Alignment.bottomRight,
                                        child: CustomText(
                                          timeStr,
                                          color: isU1 ? AppColors.ash : AppColors.beige.withOpacity(0.7),
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ),
              ],
            ),
    );
  }
}

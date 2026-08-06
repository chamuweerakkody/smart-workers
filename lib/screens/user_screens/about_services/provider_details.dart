import 'dart:io';
import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:day_night_time_picker/day_night_time_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import 'package:smart_workers/components/common_back_button.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';

import 'package:smart_workers/helpers/calendar.dart';
import 'package:smart_workers/helpers/rating_bar.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/helpers/snack_bar.dart';
import 'package:smart_workers/helpers/time_selector.dart';
import 'package:smart_workers/database/database_helper.dart';

import 'package:smart_workers/screens/user_screens/about_services/widgets/customer_review_card.dart';
import 'package:smart_workers/screens/user_screens/about_services/widgets/name_number_textfield.dart';
import 'package:smart_workers/screens/user_screens/about_services/widgets/time_date_tile.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ProviderDetails extends StatefulWidget {
  const ProviderDetails({required this.provider, super.key});

  final Map<String, dynamic> provider;

  @override
  State<ProviderDetails> createState() => _ProviderDetailsState();
}

class _ProviderDetailsState extends State<ProviderDetails> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  // User input states
  String selectedDate = "Select Date";
  String selectedTime = "Select Start Time";
  String selectedEndTime = "Select End Time";

  Time time = Time(hour: 10, minute: 00);
  Time endTime = Time(hour: 12, minute: 00);

  double workingHours = 0.0;
  double totalPaymentAmount = 0.0;
  String? _conflictError;

  List<Map<String, dynamic>> _providerReviews = [];
  double _avgRating = 0.0;
  int _reviewCount = 0;
  bool _loadingReviews = true;

  @override
  void initState() {
    super.initState();
    nameController.text = SessionManager.userName;
    phoneController.text = SessionManager.userPhone;
    _loadReviews();
  }

  void _resetInputFields() {
    phoneController.text = SessionManager.userPhone;

    setState(() {
      selectedDate = "Select Date";
      selectedTime = "Select Start Time";
      selectedEndTime = "Select End Time";
      time = Time(hour: 10, minute: 00);
      endTime = Time(hour: 12, minute: 00);
      workingHours = 0.0;
      totalPaymentAmount = 0.0;
      _conflictError = null;
    });
  }

  int _parseTimeToMinutes(String timeStr) {
    timeStr = timeStr.trim().replaceAll(RegExp(r'\s+'), ' ');
    final parts = timeStr.split(' ');
    if (parts.length < 2) return 0;

    final timeParts = parts[0].split(':');
    if (timeParts.length < 2) return 0;

    int hour = int.tryParse(timeParts[0]) ?? 0;
    int minute = int.tryParse(timeParts[1]) ?? 0;
    String period = parts[1].toUpperCase();

    if (period.contains('PM') && hour < 12) {
      hour += 12;
    } else if (period.contains('AM') && hour == 12) {
      hour = 0;
    }

    return hour * 60 + minute;
  }

  Future<void> _checkAvailabilityConflict(StateSetter setModalState) async {
    if (selectedDate == "Select Date" || selectedTime == "Select Start Time" || selectedEndTime == "Select End Time") {
      setModalState(() {
        _conflictError = null;
      });
      return;
    }

    final workerId = widget.provider['id'] ?? widget.provider['user_id'];
    if (workerId == null) return;

    final db = await DatabaseHelper.instance.database;

    // Check daily limit of 10 appointments (excluding cancelled ones)
    final List<Map<String, dynamic>> dailyBookings = await db.query(
      'bookings',
      where: 'worker_id = ? AND booking_date = ? AND status != ?',
      whereArgs: [workerId, selectedDate, 'CANCELLED'],
    );

    if (dailyBookings.length >= 10) {
      setModalState(() {
        _conflictError = "This worker has reached the daily limit of 10 appointments on this date. Please select another date.";
      });
      return;
    }

    final List<Map<String, dynamic>> maps = await db.query(
      'bookings',
      where: 'worker_id = ? AND booking_date = ? AND (status = ? OR status = ?)',
      whereArgs: [workerId, selectedDate, 'ACCEPTED', 'STARTED'],
    );

    if (maps.isEmpty) {
      setModalState(() {
        _conflictError = null;
      });
      return;
    }

    int selectedStart = time.hour * 60 + time.minute;
    int selectedEnd = endTime.hour * 60 + endTime.minute;

    for (var map in maps) {
      final bookingTime = map['booking_time'] as String; // e.g. "10:00 AM - 12:00 PM (2.0 hrs)"
      final parts = bookingTime.split(' - ');
      if (parts.length >= 2) {
        final startStr = parts[0].trim();
        var endStr = parts[1].trim();
        if (endStr.contains('(')) {
          endStr = endStr.split('(')[0].trim();
        }

        int existingStart = _parseTimeToMinutes(startStr);
        int existingEnd = _parseTimeToMinutes(endStr);

        // Overlap formula: A < D and C < B
        if (selectedStart < existingEnd && existingStart < selectedEnd) {
          final serviceName = map['service_name'] ?? 'appointment';
          setModalState(() {
            _conflictError = "Conflict: Worker is already booked for $serviceName on this date from $startStr to $endStr.";
          });
          return;
        }
      }
    }

    setModalState(() {
      _conflictError = null;
    });
  }

  void _loadReviews() async {
    final workerId = widget.provider['id'] ?? widget.provider['user_id'] ?? 2;
    final list = await DatabaseHelper.instance.getReviewsForWorker(workerId);
    
    double sum = 0.0;
    for (var r in list) {
      sum += (r['rating'] as num).toDouble();
    }
    double avg = list.isNotEmpty ? sum / list.length : (widget.provider['rating'] ?? 0.0);
    
    if (!mounted) return;
    setState(() {
      _providerReviews = list;
      _avgRating = avg;
      _reviewCount = list.length;
      _loadingReviews = false;
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void clearBookingFields() {
    nameController.text = SessionManager.userName;
    phoneController.text = SessionManager.userPhone;

    setState(() {
      selectedDate = "Select Date";
      selectedTime = "Select Start Time";
      selectedEndTime = "Select End Time";
      time = Time(hour: 10, minute: 00);
      endTime = Time(hour: 12, minute: 00);
      workingHours = 0.0;
      totalPaymentAmount = 0.0;
    });
  }

  void _calculateHoursAndPayment(StateSetter setModalState, String paymentMethod, double clientDeferredFee) {
    if (selectedTime != "Select Start Time" && selectedEndTime != "Select End Time") {
      final startMin = time.hour * 60 + time.minute;
      final endMin = endTime.hour * 60 + endTime.minute;
      final diff = endMin - startMin;

      if (diff > 0) {
        final hours = diff / 60.0;
        final hourlyRateStr = widget.provider['hourly_rate'] ?? '1000 LKR/hr';
        final cleanText = hourlyRateStr.replaceAll('Rs.', '').replaceAll('Rs', '').replaceAll('LKR', '').replaceAll('/hr', '').trim();
        final numericPart = cleanText.replaceAll(RegExp(r'[^0-9.]'), '');
        final rate = double.tryParse(numericPart) ?? 1000.0;

        final basePay = hours * rate;
        double fee = 0.0;
        if (paymentMethod == 'Card') {
          fee = (basePay * 0.05) + clientDeferredFee;
        }

        setModalState(() {
          workingHours = hours;
          totalPaymentAmount = basePay + fee;
        });
      } else {
        setModalState(() {
          workingHours = 0.0;
          totalPaymentAmount = 0.0;
        });
      }
    }
  }

  bool _isPastTime(Time selectedTime, String dateString) {
    final now = DateTime.now();
    final todayStr = DateFormat('dd MMM yyyy').format(now);
    if (dateString == todayStr) {
      final selectedDateTime = DateTime(
        now.year,
        now.month,
        now.day,
        selectedTime.hour,
        selectedTime.minute,
      );
      return selectedDateTime.isBefore(now);
    }
    return false;
  }

  void _showBookingRegisteredDialog({
    required BuildContext context,
    required String paymentMethod,
    required double amount,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.beige,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.primaryColor, width: 2),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.green,
                      width: 2,
                    ),
                  ),
                  child: const Icon(
                    Icons.check_circle_rounded,
                    color: Colors.green,
                    size: 50,
                  ),
                ),
                const SizedBox(height: 20),
                CustomText(
                  "Booking Registered!",
                  color: AppColors.primaryColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 15),
                CustomText(
                  paymentMethod == 'Cash'
                      ? "Your booking for Rs. ${amount.toStringAsFixed(2)} has been successfully registered. Please pay in cash after the service is completed."
                      : "Your booking for Rs. ${amount.toStringAsFixed(2)} has been registered. Card payment will be required after the worker completes the task.",
                  color: AppColors.primaryColor.withOpacity(0.8),
                  fontSize: 14,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                CustomButton(
                  containerColor: AppColors.primaryColor,
                  color: AppColors.beige,
                  text: "Great!",
                  onTap: () {
                    Navigator.pop(dialogContext); // Close dialog
                    Navigator.pop(context); // Close booking sheet
                    clearBookingFields();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _confirmBooking({
    required String paymentMethod,
    required String address,
    required double basePayment,
    required double clientFee,
    required double providerFee,
    required double clientDeferredFee,
    required double providerDeferredFee,
    required int clientCashCount,
    required double hourlyRate,
  }) async {
    final customerName = nameController.text.trim();
    final customerPhone = phoneController.text.trim();

    final workerId = widget.provider['id'] ?? widget.provider['user_id'] ?? 2;
    final serviceName = widget.provider['service_name'] ?? 'Gardener';

    final bookingData = {
      'user_id': SessionManager.userId,
      'worker_id': workerId,
      'service_name': serviceName,
      'customer_name': customerName,
      'customer_phone': customerPhone,
      'booking_date': selectedDate,
      'booking_time': "$selectedTime - $selectedEndTime (${workingHours.toStringAsFixed(1)} hrs)",
      'total_payment': "Rs. ${totalPaymentAmount.toStringAsFixed(2)} ($paymentMethod)",
      'status': 'PENDING',
      'address': address,
      'base_payment': basePayment,
      'client_fee': clientFee,
      'provider_fee': providerFee,
      'hourly_rate': hourlyRate,
    };

    // Store in SQLite
    await DatabaseHelper.instance.createBooking(bookingData);

    // Update deferred balances and counts!
    if (paymentMethod == 'Cash') {
      final deferredCharge = basePayment * 0.05;
      final newClientDeferred = clientDeferredFee + deferredCharge;
      final newProviderDeferred = providerDeferredFee + deferredCharge;
      final newCashCount = clientCashCount + 1;

      await DatabaseHelper.instance.updateDeferredFeeAndCashCount(
        userId: SessionManager.userId,
        deferredFee: newClientDeferred,
        continuousCashCount: newCashCount,
      );
      await DatabaseHelper.instance.updateDeferredFeeAndCashCount(
        userId: workerId,
        deferredFee: newProviderDeferred,
        continuousCashCount: 0,
      );
    } else {
      await DatabaseHelper.instance.updateDeferredFeeAndCashCount(
        userId: SessionManager.userId,
        deferredFee: 0.0,
        continuousCashCount: 0,
      );
      await DatabaseHelper.instance.updateDeferredFeeAndCashCount(
        userId: workerId,
        deferredFee: 0.0,
        continuousCashCount: 0,
      );
    }

    if (!mounted) return;

    // Show Success Dialog
    _showBookingRegisteredDialog(
      context: context,
      paymentMethod: paymentMethod,
      amount: totalPaymentAmount,
    );
  }

  void _showAddAddressDialog(
    BuildContext sheetContext,
    StateSetter setModalState,
    List<Map<String, dynamic>> userAddresses,
    Function(List<Map<String, dynamic>> updatedAddresses, Map<String, dynamic> newAddress) onAddressAdded,
  ) {
    final TextEditingController addressTitleController = TextEditingController();
    final TextEditingController addressContentController = TextEditingController();

    showModalBottomSheet(
      context: sheetContext,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          decoration: BoxDecoration(
            color: AppColors.beige,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  "Add Address",
                  color: AppColors.primaryColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: addressTitleController,
                  style: const TextStyle(color: AppColors.primaryColor),
                  decoration: const InputDecoration(
                    labelText: "Address Title (e.g. Home, Work)",
                    labelStyle: TextStyle(color: AppColors.ash),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: AppColors.primaryColor),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: addressContentController,
                  style: const TextStyle(color: AppColors.primaryColor),
                  decoration: const InputDecoration(
                    labelText: "Full Address",
                    labelStyle: TextStyle(color: AppColors.ash),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: AppColors.primaryColor),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: CustomButton(
                    containerColor: AppColors.primaryColor,
                    color: AppColors.beige,
                    text: "Save Address",
                    onTap: () async {
                      final title = addressTitleController.text.trim();
                      final addressStr = addressContentController.text.trim();

                      if (title.isEmpty || addressStr.isEmpty) {
                        SnackBarr.showSnackBar(context, "Please enter all fields.", type: AnimatedSnackBarType.warning);
                        return;
                      }

                      final newAddrMap = {
                        'user_id': SessionManager.userId,
                        'title': title,
                        'address': addressStr,
                      };

                      final newId = await DatabaseHelper.instance.addAddress(newAddrMap);
                      final completeAddr = {
                        'id': newId,
                        'user_id': SessionManager.userId,
                        'title': title,
                        'address': addressStr,
                      };

                      final list = await DatabaseHelper.instance.getAddressesForUser(SessionManager.userId);
                      onAddressAdded(list, completeAddr);
                      if (context.mounted) {
                        Navigator.pop(context);
                        SnackBarr.showSnackBar(context, "Address added successfully!", type: AnimatedSnackBarType.success);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }



  @override
  Widget build(BuildContext context) {
    final name = widget.provider['name'] ?? 'John Silva';
    final serviceName = widget.provider['service_name'] ?? 'Gardener';
    final hourlyRate = widget.provider['hourly_rate'] ?? '1000 LKR/hr';
    final bio = widget.provider['bio'] ?? 'I provide high-quality services including routine maintenance, specialized projects, and custom repairs.';

    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 300,
                    width: double.infinity,
                    child: (() {
                      final path = widget.provider['profile_picture'];
                      if (path != null && path != 'default' && path.toString().isNotEmpty) {
                        final file = File(path.toString());
                        if (file.existsSync()) {
                          return Image.file(
                            file,
                            fit: BoxFit.cover,
                          );
                        }
                      }
                      return Image.asset(
                        "assets/icons/profile.png",
                        fit: BoxFit.cover,
                      );
                    })(),
                  ),

                  Container(
                    padding: const EdgeInsets.only(
                      left: 15,
                      right: 15,
                      top: 25,
                      bottom: 120,
                    ),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.beige,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(40),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      CustomText(
                                        name,
                                        color: AppColors.primaryColor,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      if (widget.provider['is_verified'] == 1) ...[
                                        const SizedBox(width: 6),
                                        const Icon(
                                          Icons.verified_rounded,
                                          color: Colors.green,
                                          size: 18,
                                        ),
                                      ],
                                    ],
                                  ),

                                  CustomText(
                                    "$serviceName Specialist",
                                    color: AppColors.ash,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ],
                              ),
                            ),

                            CustomText(
                              "Rs. $hourlyRate",
                              color: AppColors.primaryColor,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ],
                        ),

                        const SizedBox(height: 25),

                        CustomText(
                          "Service Description",
                          color: AppColors.primaryColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),

                        const SizedBox(height: 5),

                        CustomText(
                          bio,
                          color: AppColors.ash,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),

                        const SizedBox(height: 25),

                        CustomText(
                          "Ratings & Reviews",
                          color: AppColors.primaryColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),

                        const SizedBox(height: 10),

                        Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color:
                                AppColors.primaryColor.withOpacity(
                              0.2,
                            ),
                            borderRadius:
                                BorderRadius.circular(15),
                          ),
                          child: Row(
                            crossAxisAlignment:
                                CrossAxisAlignment.center,
                            children: [
                              CustomText(
                                _avgRating.toStringAsFixed(1),
                                color: AppColors.primaryColor,
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                              ),
                              const SizedBox(width: 15),
                              Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  CommonRatingBar(
                                    initialRating: _avgRating,
                                    itemSize: 18,
                                    onRatingUpdate: (_) {},
                                  ),
                                  const SizedBox(height: 5),
                                  CustomText(
                                    "$_reviewCount Reviews",
                                    color: AppColors.ash,
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 15),

                        _loadingReviews
                            ? const Center(child: CircularProgressIndicator())
                            : _providerReviews.isEmpty
                                ? Center(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 20),
                                      child: CustomText(
                                        "No customer reviews yet.",
                                        color: AppColors.ash,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  )
                                : ListView.builder(
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemCount: _providerReviews.length,
                                    itemBuilder: (context, index) {
                                      return CustomerReviewCard(review: _providerReviews[index]);
                                    },
                                  ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              top: 30,
              left: 20,
              child: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white,
                child: CommonBackButton(
                  color: AppColors.primaryColor,
                  size: 18,
                ),
              ),
            ),

            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                color: AppColors.beige,
                child: SafeArea(
                  top: false,
                  child: CustomButton(
                    text: "Book Service Now",
                    containerColor: AppColors.primaryColor,
                    color: AppColors.beige,
                    onTap: () {
                      _resetInputFields();
                      List<Map<String, dynamic>> userAddresses = [];
                      Map<String, dynamic>? selectedAddress;
                      bool firstLoad = true;
                      String selectedPaymentMethod = 'Card';
                      double clientDeferredFee = 0.0;
                      double providerDeferredFee = 0.0;
                      int clientCashCount = 0;

                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        builder: (context) {
                          return StatefulBuilder(
                            builder: (context, setModalState) {
                              if (firstLoad) {
                                firstLoad = false;
                                Future.wait([
                                  DatabaseHelper.instance.getAddressesForUser(SessionManager.userId),
                                  DatabaseHelper.instance.getUserById(SessionManager.userId),
                                  DatabaseHelper.instance.getUserById(widget.provider['id'] ?? widget.provider['user_id'] ?? 2),
                                ]).then((results) {
                                  final addrList = results[0] as List<Map<String, dynamic>>;
                                  final clientUser = results[1] as Map<String, dynamic>?;
                                  final providerUser = results[2] as Map<String, dynamic>?;

                                  setModalState(() {
                                    userAddresses = List<Map<String, dynamic>>.from(addrList);
                                    if (addrList.isNotEmpty) {
                                      selectedAddress = addrList.first;
                                    }
                                    if (clientUser != null) {
                                      clientDeferredFee = (clientUser['deferred_fee'] as num?)?.toDouble() ?? 0.0;
                                      clientCashCount = (clientUser['continuous_cash_count'] as num?)?.toInt() ?? 0;
                                      if (clientCashCount >= 2) {
                                        selectedPaymentMethod = 'Card';
                                      }
                                    }
                                    if (providerUser != null) {
                                      providerDeferredFee = (providerUser['deferred_fee'] as num?)?.toDouble() ?? 0.0;
                                    }
                                    _calculateHoursAndPayment(setModalState, selectedPaymentMethod, clientDeferredFee);
                                  });
                                });
                              }

                              return Padding(
                                padding: EdgeInsets.only(
                                  bottom: MediaQuery.of(context).viewInsets.bottom,
                                ),
                                child: Container(
                                  padding: const EdgeInsets.fromLTRB(15, 55, 15, 40),
                                  decoration: BoxDecoration(
                                    color: AppColors.beige,
                                    borderRadius: BorderRadius.circular(40),
                                  ),
                                  child: SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        CustomText(
                                          "Complete your Booking",
                                          color: AppColors.primaryColor,
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        const SizedBox(height: 20),
                                        NameNumberTextField(
                                          icon: Icons.person,
                                          hintText: "Your Name",
                                          controller: nameController,
                                        ),
                                        NameNumberTextField(
                                          icon: Icons.phone,
                                          hintText: "Phone Number",
                                          controller: phoneController,
                                          keyboardType: TextInputType.phone,
                                          maxLength: 10,
                                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                        ),
                                        
                                         // Calendar date
                                         InkWell(
                                           onTap: () async {
                                             final dates = await Calendar.showCalendar(context);
                                             if (dates != null && dates.isNotEmpty && dates[0] != null) {
                                               final pickedStr = DateFormat('dd MMM yyyy').format(dates[0]!);
                                               final now = DateTime.now();
                                               final todayStr = DateFormat('dd MMM yyyy').format(now);
                                               
                                               if (pickedStr == todayStr) {
                                                 if (!mounted) return;
                                                 // Reset start time if it is in the past for today
                                                 if (selectedTime != "Select Start Time" && _isPastTime(time, pickedStr)) {
                                                   setModalState(() {
                                                     selectedTime = "Select Start Time";
                                                     time = Time(hour: now.hour + 1, minute: 0);
                                                   });
                                                   SnackBarr.showSnackBar(context, "Reset start time as it has already passed today.", type: AnimatedSnackBarType.warning);
                                                 }
                                                 // Reset end time if it is in the past for today
                                                 if (selectedEndTime != "Select End Time" && _isPastTime(endTime, pickedStr)) {
                                                   setModalState(() {
                                                     selectedEndTime = "Select End Time";
                                                     endTime = Time(hour: now.hour + 2, minute: 0);
                                                   });
                                                   SnackBarr.showSnackBar(context, "Reset end time as it has already passed today.", type: AnimatedSnackBarType.warning);
                                                 }
                                                 _calculateHoursAndPayment(setModalState, selectedPaymentMethod, clientDeferredFee);
                                               }
                                               
                                               setModalState(() {
                                                 selectedDate = pickedStr;
                                               });
                                               _checkAvailabilityConflict(setModalState);
                                             }
                                           },
                                           child: TimeDateTile(
                                             icon: Icons.calendar_today_rounded,
                                             text: selectedDate,
                                           ),
                                         ),

                                         // Start Time
                                         InkWell(
                                           onTap: () {
                                             TimePickerHelper.showTimePickerDialog(
                                               context,
                                               time: time,
                                               onChange: (selected) {
                                                 if (_isPastTime(selected, selectedDate)) {
                                                   SnackBarr.showSnackBar(context, "Selected start time has already passed today.", type: AnimatedSnackBarType.warning);
                                                   return;
                                                 }
                                                 setModalState(() {
                                                   time = selected;
                                                   selectedTime = "${selected.hourOfPeriod.toString().padLeft(2, '0')}:${selected.minute.toString().padLeft(2, '0')} ${selected.period == DayPeriod.am ? "AM" : "PM"}";
                                                 });
                                                 _calculateHoursAndPayment(setModalState, selectedPaymentMethod, clientDeferredFee);
                                                 _checkAvailabilityConflict(setModalState);
                                               },
                                             );
                                           },
                                           child: TimeDateTile(
                                             icon: Icons.access_time_rounded,
                                             text: "Start: $selectedTime",
                                           ),
                                         ),

                                         // End Time
                                         InkWell(
                                           onTap: () {
                                             TimePickerHelper.showTimePickerDialog(
                                               context,
                                               time: endTime,
                                               onChange: (selected) {
                                                 if (_isPastTime(selected, selectedDate)) {
                                                   SnackBarr.showSnackBar(context, "Selected end time has already passed today.", type: AnimatedSnackBarType.warning);
                                                   return;
                                                 }
                                                 setModalState(() {
                                                   endTime = selected;
                                                   selectedEndTime = "${selected.hourOfPeriod.toString().padLeft(2, '0')}:${selected.minute.toString().padLeft(2, '0')} ${selected.period == DayPeriod.am ? "AM" : "PM"}";
                                                 });
                                                 _calculateHoursAndPayment(setModalState, selectedPaymentMethod, clientDeferredFee);
                                                 _checkAvailabilityConflict(setModalState);
                                               },
                                             );
                                           },
                                           child: TimeDateTile(
                                             icon: Icons.access_time_rounded,
                                             text: "End: $selectedEndTime",
                                           ),
                                         ),

                                         if (_conflictError != null) ...[
                                           const SizedBox(height: 10),
                                           Container(
                                             padding: const EdgeInsets.all(12),
                                             margin: const EdgeInsets.symmetric(horizontal: 10),
                                             decoration: BoxDecoration(
                                               color: Colors.red.shade50,
                                               border: Border.all(color: Colors.red.shade200),
                                               borderRadius: BorderRadius.circular(8),
                                             ),
                                             child: Row(
                                               children: [
                                                 const Icon(Icons.error_outline_rounded, color: Colors.red),
                                                 const SizedBox(width: 10),
                                                 Expanded(
                                                   child: CustomText(
                                                     _conflictError!,
                                                     color: Colors.red.shade900,
                                                     fontSize: 13,
                                                     fontWeight: FontWeight.bold,
                                                   ),
                                                 ),
                                               ],
                                             ),
                                           ),
                                         ],

                                         // Address selection block
                                         const SizedBox(height: 20),
                                         CustomText(
                                           "Select Service Address",
                                           color: AppColors.primaryColor,
                                           fontSize: 16,
                                           fontWeight: FontWeight.bold,
                                         ),
                                         const SizedBox(height: 10),
                                         if (userAddresses.isEmpty) ...[
                                           Center(
                                             child: Column(
                                               children: [
                                                 CustomText(
                                                   "No saved addresses.",
                                                   color: AppColors.ash,
                                                   fontSize: 13,
                                                 ),
                                                 const SizedBox(height: 5),
                                                 TextButton.icon(
                                                   onPressed: () => _showAddAddressDialog(context, setModalState, userAddresses, (updatedAddresses, newAddress) {
                                                     setModalState(() {
                                                       userAddresses.clear();
                                                       userAddresses.addAll(updatedAddresses);
                                                       selectedAddress = newAddress;
                                                     });
                                                   }),
                                                   icon: Icon(Icons.add, color: AppColors.primaryColor),
                                                   label: CustomText("Add New Address", color: AppColors.primaryColor, fontWeight: FontWeight.bold),
                                                 ),
                                               ],
                                             ),
                                           ),
                                         ] else ...[
                                           SizedBox(
                                             height: 50,
                                             child: ListView.builder(
                                               scrollDirection: Axis.horizontal,
                                               itemCount: userAddresses.length,
                                               itemBuilder: (context, idx) {
                                                 final addr = userAddresses[idx];
                                                 final isSelected = selectedAddress?['id'] == addr['id'];
                                                 final displayStr = "${addr['title']}: ${addr['address']}";

                                                 return GestureDetector(
                                                   onTap: () {
                                                     setModalState(() {
                                                       selectedAddress = addr;
                                                     });
                                                   },
                                                   child: Container(
                                                     margin: const EdgeInsets.only(right: 8),
                                                     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                                     decoration: BoxDecoration(
                                                       color: isSelected ? AppColors.primaryColor : Colors.white,
                                                       borderRadius: BorderRadius.circular(10),
                                                       border: Border.all(color: AppColors.primaryColor),
                                                     ),
                                                     child: Center(
                                                       child: CustomText(
                                                         displayStr,
                                                         color: isSelected ? Colors.white : AppColors.primaryColor,
                                                         fontWeight: FontWeight.bold,
                                                         fontSize: 13,
                                                       ),
                                                     ),
                                                   ),
                                                 );
                                               },
                                             ),
                                           ),
                                           const SizedBox(height: 10),
                                           Center(
                                             child: TextButton.icon(
                                               onPressed: () => _showAddAddressDialog(context, setModalState, userAddresses, (updatedAddresses, newAddress) {
                                                 setModalState(() {
                                                   userAddresses.clear();
                                                   userAddresses.addAll(updatedAddresses);
                                                   selectedAddress = newAddress;
                                                 });
                                               }),
                                               icon: Icon(Icons.add, color: AppColors.primaryColor, size: 18),
                                               label: CustomText("Add Different Address", color: AppColors.primaryColor, fontWeight: FontWeight.bold, fontSize: 13),
                                             ),
                                           ),
                                         ],

                                        const SizedBox(height: 15),

                                         Row(
                                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                           children: [
                                             CustomText(
                                               "Working Hours",
                                               color: AppColors.primaryColor,
                                               fontSize: 15,
                                               fontWeight: FontWeight.bold,
                                             ),
                                             CustomText(
                                               "${workingHours.toStringAsFixed(1)} hrs",
                                               color: AppColors.primaryColor,
                                               fontSize: 15,
                                               fontWeight: FontWeight.bold,
                                             ),
                                           ],
                                         ),

                                         Row(
                                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                           children: [
                                             CustomText(
                                               selectedPaymentMethod == 'Card' && clientDeferredFee > 0
                                                   ? "Platform Fee (5% + Deferred)"
                                                   : "Platform Fee (5%)",
                                               color: AppColors.primaryColor,
                                               fontSize: 15,
                                               fontWeight: FontWeight.bold,
                                             ),
                                             CustomText(
                                               "Rs. ${(selectedPaymentMethod == 'Card' ? (workingHours * parseHourlyRate(widget.provider['hourly_rate'] ?? '1000') * 0.05 + clientDeferredFee) : 0.0).toStringAsFixed(2)}",
                                               color: AppColors.primaryColor,
                                               fontSize: 15,
                                               fontWeight: FontWeight.bold,
                                             ),
                                           ],
                                         ),

                                         Row(
                                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                           children: [
                                             CustomText(
                                               "Total Payment",
                                               color: AppColors.primaryColor,
                                               fontSize: 15,
                                               fontWeight: FontWeight.bold,
                                             ),
                                             CustomText(
                                               "Rs. ${totalPaymentAmount.toStringAsFixed(2)}",
                                               color: AppColors.primaryColor,
                                               fontSize: 16,
                                               fontWeight: FontWeight.bold,
                                             ),
                                           ],
                                         ),
                                        const SizedBox(height: 20),

                                        CustomText(
                                          "Select Payment Method",
                                          color: AppColors.primaryColor,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        const SizedBox(height: 10),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: GestureDetector(
                                                onTap: () {
                                                  setModalState(() {
                                                    selectedPaymentMethod = 'Card';
                                                    _calculateHoursAndPayment(setModalState, 'Card', clientDeferredFee);
                                                  });
                                                },
                                                child: Container(
                                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                                  decoration: BoxDecoration(
                                                    color: selectedPaymentMethod == 'Card' ? AppColors.primaryColor : Colors.white,
                                                    borderRadius: BorderRadius.circular(10),
                                                    border: Border.all(color: AppColors.primaryColor),
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      Icon(
                                                        Icons.credit_card_rounded,
                                                        color: selectedPaymentMethod == 'Card' ? Colors.white : AppColors.primaryColor,
                                                        size: 18,
                                                      ),
                                                      const SizedBox(width: 8),
                                                      CustomText(
                                                        "Card",
                                                        color: selectedPaymentMethod == 'Card' ? Colors.white : AppColors.primaryColor,
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: 14,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            Expanded(
                                              child: GestureDetector(
                                                onTap: clientCashCount >= 2
                                                    ? null
                                                    : () {
                                                        setModalState(() {
                                                          selectedPaymentMethod = 'Cash';
                                                          _calculateHoursAndPayment(setModalState, 'Cash', clientDeferredFee);
                                                        });
                                                      },
                                                child: Container(
                                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                                  decoration: BoxDecoration(
                                                    color: clientCashCount >= 2
                                                        ? Colors.grey.shade100
                                                        : (selectedPaymentMethod == 'Cash' ? AppColors.primaryColor : Colors.white),
                                                    borderRadius: BorderRadius.circular(10),
                                                    border: Border.all(color: clientCashCount >= 2 ? Colors.grey.shade300 : AppColors.primaryColor),
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      Icon(
                                                        Icons.payments_rounded,
                                                        color: clientCashCount >= 2
                                                            ? Colors.grey
                                                            : (selectedPaymentMethod == 'Cash' ? Colors.white : AppColors.primaryColor),
                                                        size: 18,
                                                      ),
                                                      const SizedBox(width: 8),
                                                      CustomText(
                                                        "Cash",
                                                        color: clientCashCount >= 2
                                                            ? Colors.grey
                                                            : (selectedPaymentMethod == 'Cash' ? Colors.white : AppColors.primaryColor),
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: 14,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        
                                        if (clientCashCount >= 2) ...[
                                          const SizedBox(height: 8),
                                          CustomText(
                                            "Cash disabled: Max 2 consecutive cash bookings reached. Use Card to reset.",
                                            color: Colors.red.shade900,
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ],
                                        const SizedBox(height: 20),

                                        if (selectedPaymentMethod == 'Card') ...[
                                          Container(
                                            width: double.infinity,
                                            padding: const EdgeInsets.all(15),
                                            decoration: BoxDecoration(
                                              color: AppColors.primaryColor.withOpacity(0.08),
                                              borderRadius: BorderRadius.circular(12),
                                              border: Border.all(color: AppColors.primaryColor.withOpacity(0.2)),
                                            ),
                                            child: Row(
                                              children: [
                                                Icon(Icons.info_outline_rounded, color: AppColors.primaryColor, size: 20),
                                                const SizedBox(width: 12),
                                                Expanded(
                                                  child: CustomText(
                                                    "Card payment: You will be prompted to enter your payment card details after the worker has completed the job.",
                                                    color: AppColors.primaryColor,
                                                    fontSize: 13,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ] else ...[
                                          Container(
                                            width: double.infinity,
                                            padding: const EdgeInsets.all(15),
                                            decoration: BoxDecoration(
                                              color: AppColors.primaryColor.withOpacity(0.08),
                                              borderRadius: BorderRadius.circular(12),
                                              border: Border.all(color: AppColors.primaryColor.withOpacity(0.2)),
                                            ),
                                            child: Row(
                                              children: [
                                                Icon(Icons.info_outline_rounded, color: AppColors.primaryColor, size: 20),
                                                const SizedBox(width: 12),
                                                Expanded(
                                                  child: CustomText(
                                                    "Cash payment: You will pay the provider directly in cash upon job completion.",
                                                    color: AppColors.primaryColor,
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],

                                        const SizedBox(height: 25),

                                        Align(
                                          alignment: Alignment.bottomCenter,
                                          child: CustomButton(
                                            text: "Confirm Booking",
                                            containerColor: AppColors.primaryColor,
                                            color: AppColors.beige,
                                            onTap: () {
                                              if (nameController.text.trim().isEmpty || 
                                                  phoneController.text.trim().isEmpty || 
                                                  selectedDate == "Select Date" || 
                                                  selectedTime == "Select Start Time" || 
                                                  selectedEndTime == "Select End Time") {
                                                SnackBarr.showSnackBar(context, "Please complete name, phone, date, start and end times first.", type: AnimatedSnackBarType.warning);
                                                return;
                                              }
                                              
                                              final phoneStr = phoneController.text.trim();
                                              if (phoneStr.length != 10 || !RegExp(r'^\d{10}$').hasMatch(phoneStr)) {
                                                SnackBarr.showSnackBar(context, "Phone number must be exactly 10 digits.", type: AnimatedSnackBarType.warning);
                                                return;
                                              }
                                              if (_conflictError != null) {
                                                SnackBarr.showSnackBar(context, _conflictError!, type: AnimatedSnackBarType.warning);
                                                return;
                                              }
                                              if (workingHours <= 0) {
                                                SnackBarr.showSnackBar(context, "End time must be after start time.", type: AnimatedSnackBarType.warning);
                                                return;
                                              }

                                              // Past Time validation for current day bookings
                                              final now = DateTime.now();
                                              final todayStr = DateFormat('dd MMM yyyy').format(now);
                                              if (selectedDate == todayStr) {
                                                try {
                                                  final timeParts = selectedTime.split(' ');
                                                  final timeStr = timeParts[0]; // e.g. "10:30"
                                                  final amPm = timeParts[1]; // e.g. "AM"
                                                  
                                                  final hourMin = timeStr.split(':');
                                                  int hour = int.parse(hourMin[0]);
                                                  int minute = int.parse(hourMin[1]);
                                                  
                                                  if (amPm == 'PM' && hour < 12) {
                                                    hour += 12;
                                                  } else if (amPm == 'AM' && hour == 12) {
                                                    hour = 0;
                                                  }
                                                  
                                                  final selectedDateTime = DateTime(now.year, now.month, now.day, hour, minute);
                                                  if (selectedDateTime.isBefore(now)) {
                                                    SnackBarr.showSnackBar(context, "Selected start time has already passed today.", type: AnimatedSnackBarType.warning);
                                                    return;
                                                  }
                                                } catch (e) {
                                                  // Fallback
                                                }
                                              }

                                              if (selectedAddress == null) {
                                                SnackBarr.showSnackBar(context, "Please add and select a service address.", type: AnimatedSnackBarType.warning);
                                                return;
                                              }
                                              
                                              final rate = parseHourlyRate(widget.provider['hourly_rate'] ?? '1000');
                                              final basePayment = workingHours * rate;
                                              
                                              double clientFee = 0.0;
                                              double providerFee = 0.0;
                                              if (selectedPaymentMethod == 'Card') {
                                                clientFee = (basePayment * 0.05) + clientDeferredFee;
                                                providerFee = (basePayment * 0.05) + providerDeferredFee;
                                              }

                                              _confirmBooking(
                                                paymentMethod: selectedPaymentMethod,
                                                address: selectedAddress!['address'],
                                                basePayment: basePayment,
                                                clientFee: clientFee,
                                                providerFee: providerFee,
                                                clientDeferredFee: clientDeferredFee,
                                                providerDeferredFee: providerDeferredFee,
                                                clientCashCount: clientCashCount,
                                                hourlyRate: rate,
                                              );
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  double parseHourlyRate(String rateText) {
    final cleanText = rateText.replaceAll('Rs.', '').replaceAll('Rs', '').replaceAll('LKR', '').replaceAll('/hr', '').trim();
    final numericOnly = cleanText.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(numericOnly) ?? 1000.0;
  }
}
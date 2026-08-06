import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';
import 'package:smart_workers/screens/provider_screens/provider_chat/provider_chat.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/database/database_helper.dart';

String formatProviderPayment(String payment) {
  try {
    final cleanText = payment.replaceAll('Rs.', '').replaceAll('Rs', '').replaceAll('LKR', '').trim();
    final parts = cleanText.split('(');
    final numericPart = parts[0].replaceAll(RegExp(r'[^0-9.]'), '');
    final amount = double.tryParse(numericPart) ?? 0.0;
    
    // Cash payments are paid directly to the provider in full (no immediate app fee deduction)
    final isCash = payment.toLowerCase().contains('cash');
    final baseAmount = isCash ? amount : (amount / 1.05);
    
    String suffix = "";
    if (parts.length > 1) {
      suffix = " (" + parts.sublist(1).join('(');
    }
    return "Rs. ${baseAmount.toStringAsFixed(2)}$suffix";
  } catch (_) {
    return payment;
  }
}

class TaskManager {
  static final ValueNotifier<List<Map<String, dynamic>>> sharedTasks = ValueNotifier([]);
  static final ValueNotifier<int> selectedCategoryIndexNotifier = ValueNotifier<int>(0);
  static final ValueNotifier<int> activeTabNotifier = ValueNotifier<int>(0);
  static final ValueNotifier<bool> showChatScreen = ValueNotifier<bool>(false);

  static Future<void> loadTasksFromDatabase() async {
    final workerId = SessionManager.userId;
    final list = await DatabaseHelper.instance.getBookingsForWorker(workerId, 'ALL');
    
    final mappedList = list.map((b) => {
      "id": b['id'],
      "customerId": b['user_id'],
      "job": b['service_name'],
      "customerName": b['customer_name'],
      "time": b['booking_time'],
      "date": b['booking_date'],
      "status": b['status'],
      "address": b['address'] ?? 'No address provided',
      "total_payment": b['total_payment'] ?? '',
      "base_payment": (b['base_payment'] as num?)?.toDouble() ?? 0.0,
      "client_fee": (b['client_fee'] as num?)?.toDouble() ?? 0.0,
      "provider_fee": (b['provider_fee'] as num?)?.toDouble() ?? 0.0,
      "hourly_rate": (b['hourly_rate'] as num?)?.toDouble() ?? 0.0,
      "extra_hours": (b['extra_hours'] as num?)?.toDouble() ?? 0.0,
    }).toList();

    sharedTasks.value = mappedList;
  }
}

class ProviderTasks extends StatefulWidget {
  const ProviderTasks({super.key});

  @override
  State<ProviderTasks> createState() => _ProviderTasksState();
}

class _ProviderTasksState extends State<ProviderTasks> {
  final List<String> categories = ["Upcoming", "Ongoing", "Completed", "Cancelled"];

  @override
  void initState() {
    super.initState();
    TaskManager.loadTasksFromDatabase();
  }

  void updateTaskStatus(int originalIndex, String newStatus) async {
    final task = TaskManager.sharedTasks.value[originalIndex];
    final bookingId = task['id'];
    if (bookingId != null) {
      final cancelledBy = newStatus == 'CANCELLED' ? 'worker' : null;
      await DatabaseHelper.instance.updateBookingStatus(bookingId, newStatus, cancelledBy: cancelledBy);
      await TaskManager.loadTasksFromDatabase();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: ValueListenableBuilder<int>(
          valueListenable: TaskManager.selectedCategoryIndexNotifier,
          builder: (context, selectedIndex, child) {
            return Column(
              children: [
                const SizedBox(height: 10),
                CustomText(
                  "My Tasks",
                  color: AppColors.darkBrown,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 10),
                
                SizedBox(
                  height: 45,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      bool isSelected = selectedIndex == index;
                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: InkWell(
                          onTap: () => TaskManager.selectedCategoryIndexNotifier.value = index,
                          borderRadius: BorderRadius.circular(25),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.darkBrown : Colors.transparent,
                              border: Border.all(color: AppColors.darkBrown),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Center(
                              child: CustomText(
                                categories[index],
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isSelected ? Colors.white : AppColors.darkBrown,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                
                Expanded(
                  child: ValueListenableBuilder<List<Map<String, dynamic>>>(
                    valueListenable: TaskManager.sharedTasks,
                    builder: (context, allTasks, child) {
                      List<Map<String, dynamic>> filteredTasks = allTasks.where((task) {
                        final status = task["status"];
                        if (selectedIndex == 0) {
                          // "Upcoming" matches ACCEPTED only
                          return status == 'ACCEPTED';
                        } else if (selectedIndex == 1) {
                          // "Ongoing" matches STARTED or UNPAID
                          return status == 'STARTED' || status == 'UNPAID';
                        } else if (selectedIndex == 2) {
                          // "Completed" matches COMPLETED
                          return status == 'COMPLETED';
                        } else {
                          // "Cancelled" matches CANCELLED
                          return status == 'CANCELLED';
                        }
                      }).toList();

                      // Date/Time Parsing Helper for sorting
                      DateTime parseBookingDateTime(Map<String, dynamic> b) {
                        try {
                          final dateStr = b['date'] ?? '';
                          final timeStr = (b['time'] ?? '').split(' - ')[0].trim();
                          final combined = "$dateStr $timeStr";
                          return DateFormat("dd MMM yyyy hh:mm a").parse(combined);
                        } catch (_) {
                          return DateTime.fromMillisecondsSinceEpoch(0);
                        }
                      }

                      if (selectedIndex == 0 || selectedIndex == 1) {
                        // Upcoming / Ongoing: Sort ascending (soonest/most urgent first at the top)
                        filteredTasks.sort((a, b) => parseBookingDateTime(a).compareTo(parseBookingDateTime(b)));
                      } else {
                        // Completed / Cancelled: Sort descending (latest first)
                        filteredTasks.sort((a, b) => parseBookingDateTime(b).compareTo(parseBookingDateTime(a)));
                      }

                      if (filteredTasks.isEmpty) {
                        return Center(
                          child: CustomText("No tasks found", color: AppColors.ash, fontSize: 16, fontWeight: FontWeight.bold),
                        );
                      }

                      return ListView.builder(
                        itemCount: filteredTasks.length,
                        itemBuilder: (context, index) {
                          final task = filteredTasks[index];
                          int originalIndex = allTasks.indexOf(task);

                          return TaskCard(
                            bookingId: task["id"],
                            job: task["job"],
                            customerId: task["customerId"] ?? 1,
                            customerName: task["customerName"],
                            time: task["time"],
                            date: task["date"],
                            status: task["status"],
                            address: task["address"] ?? 'No address provided',
                            totalPayment: task["total_payment"] ?? '',
                            basePayment: task["base_payment"] ?? 0.0,
                            clientFee: task["client_fee"] ?? 0.0,
                            providerFee: task["provider_fee"] ?? 0.0,
                            hourlyRate: task["hourly_rate"] ?? 0.0,
                            extraHours: task["extra_hours"] ?? 0.0,
                            onStatusUpdate: (newStatus) => updateTaskStatus(originalIndex, newStatus),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class TaskCard extends StatelessWidget {
  const TaskCard({
    required this.bookingId,
    required this.job,
    required this.customerId,
    required this.customerName,
    required this.time,
    required this.date,
    required this.status,
    required this.address,
    required this.totalPayment,
    required this.basePayment,
    required this.clientFee,
    required this.providerFee,
    required this.hourlyRate,
    required this.extraHours,
    required this.onStatusUpdate,
    super.key,
  });

  final int bookingId;
  final String job;
  final int customerId;
  final String customerName;
  final String time;
  final String date;
  final String status;
  final String address;
  final String totalPayment;
  final double basePayment;
  final double clientFee;
  final double providerFee;
  final double hourlyRate;
  final double extraHours;
  final Function(String) onStatusUpdate;

  void _showAddExtraTimeDialog(BuildContext context) {
    double selectedExtra = 0.5;
    final customController = TextEditingController();
    bool useCustom = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => Container(
          padding: EdgeInsets.only(
            left: 20, right: 20, top: 24,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          decoration: const BoxDecoration(
            color: AppColors.beige,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40, height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.ash,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Icon(Icons.more_time_rounded, color: AppColors.primaryColor, size: 22),
                  const SizedBox(width: 8),
                  CustomText(
                    "Add Extra Time",
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              CustomText(
                hourlyRate > 0
                    ? "Rate: Rs. ${hourlyRate.toStringAsFixed(0)}/hr"
                    : "Hourly rate not available for old bookings",
                color: AppColors.ash,
                fontSize: 13,
              ),
              if (extraHours > 0) ...[ 
                const SizedBox(height: 4),
                CustomText(
                  "Already added: ${extraHours.toStringAsFixed(1)} hr(s)",
                  color: Colors.orange,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ],
              const SizedBox(height: 20),
              // Time chips
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [0.5, 1.0, 1.5, 2.0].map((hrs) {
                  final charge = hourlyRate * hrs;
                  final isSelected = !useCustom && selectedExtra == hrs;
                  return GestureDetector(
                    onTap: () => setSheet(() {
                      selectedExtra = hrs;
                      useCustom = false;
                    }),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primaryColor : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected ? AppColors.primaryColor : AppColors.ash.withOpacity(0.4),
                          width: 1.5,
                        ),
                        boxShadow: isSelected ? [
                          BoxShadow(color: AppColors.primaryColor.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 3)),
                        ] : [],
                      ),
                      child: Column(
                        children: [
                          CustomText(
                            "${hrs}h",
                            color: isSelected ? AppColors.beige : AppColors.primaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                          if (hourlyRate > 0)
                            CustomText(
                              "+ Rs. ${charge.toStringAsFixed(0)}",
                              color: isSelected ? AppColors.beige.withOpacity(0.85) : AppColors.ash,
                              fontSize: 11,
                            ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              // Custom hours input
              GestureDetector(
                onTap: () => setSheet(() => useCustom = true),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: useCustom ? AppColors.primaryColor.withOpacity(0.07) : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: useCustom ? AppColors.primaryColor : AppColors.ash.withOpacity(0.4),
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.edit_rounded, size: 16, color: AppColors.primaryColor),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: customController,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          onTap: () => setSheet(() => useCustom = true),
                          decoration: const InputDecoration(
                            hintText: "Custom hours (e.g. 0.25, 1.5)",
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                      CustomText("hrs", color: AppColors.ash, fontSize: 13),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(ctx),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.ash),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text("Cancel", style: TextStyle(color: AppColors.ash)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.check_circle_rounded, size: 18),
                      label: const Text("Confirm Extra Time", style: TextStyle(fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        foregroundColor: AppColors.beige,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: hourlyRate == 0
                          ? null
                          : () async {
                              double finalExtra = selectedExtra;
                              if (useCustom) {
                                finalExtra = double.tryParse(customController.text.trim()) ?? 0.0;
                                if (finalExtra <= 0) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("Please enter a valid number of hours."), backgroundColor: Colors.red),
                                  );
                                  return;
                                }
                              }
                              Navigator.pop(ctx);
                              await DatabaseHelper.instance.addExtraTime(bookingId, finalExtra);
                              await TaskManager.loadTasksFromDatabase();
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text("${finalExtra}h extra time added. Customer has been notified."),
                                    backgroundColor: AppColors.primaryColor,
                                  ),
                                );
                              }
                            },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _canCancelBooking(String bookingDate, String bookingTime) {
    try {
      final startStr = bookingTime.split(' - ')[0].trim();
      final parsedDate = DateFormat('dd MMM yyyy').parse(bookingDate);
      final parsedTime = DateFormat('hh:mm a').parse(startStr);
      final bookingStart = DateTime(parsedDate.year, parsedDate.month, parsedDate.day, parsedTime.hour, parsedTime.minute);
      final now = DateTime.now();
      return bookingStart.isAfter(now) && bookingStart.difference(now).inHours >= 24;
    } catch (e) {
      return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    String buttonText = "";
    Color buttonColor = AppColors.primaryColor;

    var displayAddress = address;
    if (displayAddress.contains(': ')) {
      final parts = displayAddress.split(': ');
      if (parts.length > 1) {
        displayAddress = parts.sublist(1).join(': ');
      }
    }

    if (status == "STARTED") {
      statusColor = Colors.orange;
      buttonText = "Finish Task";
      buttonColor = Colors.orange;
    } else if (status == "UNPAID") {
      statusColor = Colors.orange;
    } else if (status == "COMPLETED") {
      statusColor = Colors.green;
    } else if (status == "CANCELLED") {
      statusColor = Colors.red;
    } else {
      // ACCEPTED or PENDING
      statusColor = Colors.blue;
      buttonText = "Start Job";
    }

    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.beige, 
        borderRadius: BorderRadius.circular(10)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              StatusCard(
                borderColor: statusColor, 
                textColor: statusColor, 
                status: status == 'PENDING' ? 'PENDING ACCEPTANCE' : (status == 'UNPAID' ? 'ONGOING' : status),
              ),
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_horiz_rounded),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                onSelected: (value) {
                  if (value == 'cancel') {
                    onStatusUpdate("CANCELLED");
                  } else if (value == 'text') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProviderChat(
                          contactId: customerId,
                          contactName: customerName,
                        ),
                      ),
                    );
                  } else if (value == 'payment') {
                    _showPaymentInvoiceDialog(context);
                  }
                },
                itemBuilder: (BuildContext context) => [
                  const PopupMenuItem(value: 'text', child: Text('Text Customer')),
                  const PopupMenuItem(value: 'payment', child: Text('View Payment Info')),
                  if (status != "COMPLETED" && status != "CANCELLED")
                    PopupMenuItem(
                      value: 'cancel',
                      enabled: _canCancelBooking(date, time),
                      child: Text(
                        'Cancel Task',
                        style: TextStyle(
                          color: _canCancelBooking(date, time) ? Colors.red : Colors.grey,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          CustomText(
            job,
            color: AppColors.primaryColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              Icon(Icons.person, color: AppColors.ash, size: 16),
              const SizedBox(width: 5),
              CustomText(
                customerName,
                fontSize: 14,
                color: AppColors.ash,
                fontWeight: FontWeight.bold,
              )
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.location_on_rounded, color: AppColors.ash, size: 16),
              const SizedBox(width: 5),
              Expanded(
                child: CustomText(
                  displayAddress,
                  fontSize: 14,
                  color: AppColors.ash,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ),
          Divider(color: AppColors.primaryColor, thickness: 1, height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.calendar_today_rounded, color: AppColors.ash, size: 14),
                  const SizedBox(width: 5),
                  CustomText(date, color: AppColors.ash, fontSize: 14, fontWeight: FontWeight.bold)
                ],
              ),
              Row(
                children: [
                  Icon(Icons.access_time_rounded, color: AppColors.ash, size: 14),
                  const SizedBox(width: 5),
                  CustomText(time, color: AppColors.ash, fontSize: 14, fontWeight: FontWeight.bold)
                ],
              )
            ],
          ),
          const SizedBox(height: 20),
          if (status == "ACCEPTED" || status == "PENDING" || status == "STARTED")
            Center(
              child: CustomButton(
                containerColor: buttonColor,
                color: AppColors.beige,
                text: buttonText.isEmpty ? (status == "STARTED" ? "Finish Task" : "Start Job") : buttonText,
                onTap: () {
                  if (status == "ACCEPTED" || status == "PENDING") {
                    onStatusUpdate("STARTED");
                  } else if (status == "STARTED") {
                    onStatusUpdate("UNPAID");
                  }
                }
              ),
            ),
          // Add Extra Time button — only visible when job is actively ongoing
          if (status == "STARTED") ...[
            const SizedBox(height: 10),
            Center(
              child: OutlinedButton.icon(
                icon: const Icon(Icons.more_time_rounded, size: 18),
                label: const Text(
                  "Add Extra Time",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primaryColor,
                  side: const BorderSide(color: AppColors.primaryColor, width: 1.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
                onPressed: () => _showAddExtraTimeDialog(context),
              ),
            ),
          ],
          if (status == "UNPAID") ...[
            if (totalPayment.contains('Cash')) ...[
              if (totalPayment.contains('Paying')) ...[
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (dialogContext) {
                            return AlertDialog(
                              backgroundColor: AppColors.beige,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                                side: BorderSide(color: AppColors.primaryColor, width: 2),
                              ),
                              title: Row(
                                children: [
                                  Icon(Icons.payments_rounded, color: AppColors.primaryColor),
                                  const SizedBox(width: 8),
                                  const CustomText("Confirm Payment", fontWeight: FontWeight.bold, fontSize: 18),
                                ],
                              ),
                              content: CustomText(
                                "Did you physically receive the cash payment of Rs. ${basePayment.toStringAsFixed(2)} from the customer?",
                                color: AppColors.primaryColor,
                                fontSize: 14,
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(dialogContext),
                                  child: const CustomText("No", fontWeight: FontWeight.bold),
                                ),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryColor),
                                  onPressed: () async {
                                    Navigator.pop(dialogContext);
                                    final cleanPrice = totalPayment.split('(')[0].trim();
                                    final updatedPayment = "$cleanPrice (Cash) (Paid)";
                                    await DatabaseHelper.instance.completeCashPayment(bookingId, updatedPayment);
                                    await TaskManager.loadTasksFromDatabase();
                                  },
                                  child: const CustomText("Yes", color: AppColors.beige, fontWeight: FontWeight.bold),
                                ),
                              ],
                            );
                          },
                        );
                      },
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        width: double.infinity,
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const CustomText(
                          "Confirm Cash Payment Received",
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ),
              ] else ...[
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.orange.shade200),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.hourglass_empty_rounded, color: Colors.orange, size: 16),
                        const SizedBox(width: 8),
                        CustomText(
                          "Waiting for Client to initiate Cash Payment",
                          color: Colors.orange.shade900,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ] else ...[
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.orange.shade200),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.hourglass_empty_rounded, color: Colors.orange, size: 16),
                      const SizedBox(width: 8),
                      CustomText(
                        "Waiting for Client Card Payment",
                        color: Colors.orange.shade900,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }

  void _showPaymentInvoiceDialog(BuildContext context) {
    String method = "Unknown";
    String statusLabel = "Pending / Unpaid";
    Color statusColor = Colors.orange;

    if (totalPayment.contains('(')) {
      final parts = totalPayment.split('(');
      if (parts.length > 1) {
        method = parts[1].replaceAll(')', '').trim();
      }
      if (totalPayment.contains('(Paid)')) {
        statusLabel = "Paid / Settled";
        statusColor = Colors.green;
      } else if (totalPayment.contains('(Refunded)')) {
        statusLabel = "Refunded";
        statusColor = Colors.blue;
      }
    }

    final netPayout = basePayment - providerFee;

    showDialog(
      context: context,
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      Icon(Icons.receipt_long_rounded, color: AppColors.primaryColor, size: 40),
                      const SizedBox(height: 10),
                      CustomText(
                        "Payment Invoice",
                        color: AppColors.primaryColor,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Divider(color: AppColors.primaryColor, thickness: 1),
                const SizedBox(height: 10),
                _invoiceRow("Service:", job),
                const SizedBox(height: 8),
                _invoiceRow("Schedule:", "$date, $time"),
                const SizedBox(height: 8),
                _invoiceRow("Payment Method:", method),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText("Payment Status:", color: AppColors.primaryColor, fontWeight: FontWeight.w600, fontSize: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: statusColor),
                      ),
                      child: CustomText(
                        statusLabel,
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _invoiceRow("Gross Hourly Rate:", "Rs. ${basePayment.toStringAsFixed(2)}"),
                const SizedBox(height: 8),
                _invoiceRow("Platform Deductions:", "Rs. ${providerFee.toStringAsFixed(2)}"),
                const SizedBox(height: 15),
                const Divider(color: AppColors.primaryColor, thickness: 1),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                      statusLabel.contains("Paid") ? "Net Amount Payout:" : "Estimated Payout:",
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    CustomText(
                      "Rs. ${netPayout.toStringAsFixed(2)}",
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                Center(
                  child: InkWell(
                    onTap: () => Navigator.pop(dialogContext),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: CustomText(
                        "Close",
                        color: AppColors.beige,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _invoiceRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(label, color: AppColors.primaryColor, fontWeight: FontWeight.w600, fontSize: 14),
        const SizedBox(width: 10),
        Expanded(
          child: CustomText(
            value,
            color: AppColors.primaryColor.withOpacity(0.8),
            fontSize: 14,
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}

class StatusCard extends StatelessWidget {
  const StatusCard({
    required this.borderColor,
    required this.textColor,
    required this.status,
    super.key,
  });

  final Color borderColor;
  final String status;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(8)
      ),
      child: CustomText(
        status,
        color: textColor,
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';
import 'package:smart_workers/screens/provider_screens/provider_chat/provider_chat.dart';

class TaskManager {
  static final ValueNotifier<List<Map<String, dynamic>>> sharedTasks = ValueNotifier([
    {
      "job": "Garden Care",
      "customerName": "Chamudi Weerakkody",
      "time": "10.30 AM - 12.30 PM",
      "date": "May 10, 2026",
      "status": "UPCOMING"
    },
  ]);

  static final ValueNotifier<int> selectedCategoryIndexNotifier = ValueNotifier<int>(0);
  
  static final ValueNotifier<int> activeTabNotifier = ValueNotifier<int>(0);
  
  static final ValueNotifier<bool> showChatScreen = ValueNotifier<bool>(false);

  static void addTask(Map<String, dynamic> newTask) {
    final currentList = List<Map<String, dynamic>>.from(sharedTasks.value);
    currentList.add(newTask);
    sharedTasks.value = currentList;
  }
}

class ProviderTasks extends StatefulWidget {
  const ProviderTasks({super.key});

  @override
  State<ProviderTasks> createState() => _ProviderTasksState();
}

class _ProviderTasksState extends State<ProviderTasks> {
  final List<String> categories = ["Upcoming", "Ongoing", "Completed", "Cancelled"];

  void updateTaskStatus(int originalIndex, String newStatus) {
    setState(() {
      TaskManager.sharedTasks.value[originalIndex]["status"] = newStatus;
      TaskManager.sharedTasks.value = List.from(TaskManager.sharedTasks.value);
    });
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
                 SizedBox(height: 10),
                
                SizedBox(
                  height: 45,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding:  EdgeInsets.symmetric(horizontal: 15),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      bool isSelected = selectedIndex == index;
                      return Padding(
                        padding:  EdgeInsets.only(right: 10),
                        child: InkWell(
                          onTap: () => TaskManager.selectedCategoryIndexNotifier.value = index,
                          borderRadius: BorderRadius.circular(25),
                          child: Container(
                            padding:  EdgeInsets.symmetric(horizontal: 20, vertical: 8),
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
                 SizedBox(height: 10),
                
                Expanded(
                  child: ValueListenableBuilder<List<Map<String, dynamic>>>(
                    valueListenable: TaskManager.sharedTasks,
                    builder: (context, allTasks, child) {
                      List<Map<String, dynamic>> filteredTasks = allTasks.where((task) {
                        return task["status"] == categories[selectedIndex].toUpperCase();
                      }).toList();

                      if (filteredTasks.isEmpty) {
                        return Center(
                          child: CustomText("No tasks found", color: AppColors.ash),
                        );
                      }

                      return ListView.builder(
                        itemCount: filteredTasks.length,
                        itemBuilder: (context, index) {
                          final task = filteredTasks[index];
                          int originalIndex = allTasks.indexOf(task);

                          return TaskCard(
                            job: task["job"],
                            customerName: task["customerName"],
                            time: task["time"],
                            date: task["date"],
                            status: task["status"],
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
    required this.job,
    required this.customerName,
    required this.time,
    required this.date,
    required this.status,
    required this.onStatusUpdate,
    super.key,
  });

  final String job;
  final String customerName;
  final String time;
  final String date;
  final String status;
  final Function(String) onStatusUpdate;

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    String buttonText = "";
    Color buttonColor = AppColors.primaryColor;

    if (status == "ONGOING") {
      statusColor = Colors.orange;
      buttonText = "Finish Task";
      buttonColor = Colors.orange;
    } else if (status == "COMPLETED") {
      statusColor = Colors.green;
    } else if (status == "CANCELLED") {
      statusColor = Colors.red;
    } else {
      statusColor = Colors.blue;
      buttonText = "Start Job";
    }

    return Container(
      padding:  EdgeInsets.all(10),
      margin:  EdgeInsets.symmetric(horizontal: 15, vertical: 10),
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
              StatusCard(borderColor: statusColor, textColor: statusColor, status: status),
              PopupMenuButton<String>(
                icon:  Icon(Icons.more_horiz_rounded),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                onSelected: (value) {
                  if (value == 'cancel') {
                    onStatusUpdate("CANCELLED");
                  } else if (value == 'text') {
                    TaskManager.activeTabNotifier.value = 2; 
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  ProviderChat()),
                    );
                  }
                },
                itemBuilder: (BuildContext context) => [
                   PopupMenuItem(value: 'call', child: Text('Call Customer')),
                   PopupMenuItem(value: 'text', child: Text('Text Customer')),
                  if (status != "COMPLETED" && status != "CANCELLED")
                     PopupMenuItem(
                      value: 'cancel', 
                      child: Text('Cancel Task', style: TextStyle(color: Colors.red))
                    ),
                ],
              ),
            ],
          ),
           SizedBox(height: 10),
          CustomText(
            job,
            color: AppColors.primaryColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
           SizedBox(height: 5),
          Row(
            children: [
              Icon(Icons.person, color: AppColors.ash, size: 16),
               SizedBox(width: 5),
              CustomText(
                customerName,
                fontSize: 14,
                color: AppColors.ash,
                fontWeight: FontWeight.bold,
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
                   SizedBox(width: 5),
                  CustomText(date, color: AppColors.ash, fontSize: 14, fontWeight: FontWeight.bold)
                ],
              ),
              Row(
                children: [
                  Icon(Icons.access_time_rounded, color: AppColors.ash, size: 14),
                   SizedBox(width: 5),
                  CustomText(time, color: AppColors.ash, fontSize: 14, fontWeight: FontWeight.bold)
                ],
              )
            ],
          ),
           SizedBox(height: 20),
          if (status == "UPCOMING" || status == "ONGOING")
            Center(
              child: CustomButton(
                containerColor: buttonColor,
                color: AppColors.beige,
                text: buttonText,
                onTap: () {
                  if (status == "UPCOMING") {
                    onStatusUpdate("ONGOING");
                  } else if (status == "ONGOING") {
                    onStatusUpdate("COMPLETED");
                  }
                }
              ),
            )
        ],
      ),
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
      padding:  EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
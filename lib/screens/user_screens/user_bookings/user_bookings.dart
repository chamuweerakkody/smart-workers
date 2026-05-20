import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/screens/user_screens/user_bookings/widgets/user_bookings_tile.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class UserBookings extends StatefulWidget {
  const UserBookings({super.key});

  @override
  State<UserBookings> createState() => _UserBookingsState();
}

class _UserBookingsState extends State<UserBookings> {

  int selectedIndex = 0;
  final List<String> categories = ["All", "Pending", "Ongoing", "Completed", "Cancelled"];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            Center(
              child: CustomText(
                "My Bookings",
                color: AppColors.darkBrown,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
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
                    onTap: () => setState(() => selectedIndex = index),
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

            SizedBox(height: 15),

            Expanded(
              child: ListView.separated(itemBuilder: (context,index){
                return UserBookingsTile();
              }, 
              separatorBuilder: (context, index) => SizedBox(height: 20), 
              itemCount: 10
              ),
            )
          ],
        ),
      ),
    );
  }
}
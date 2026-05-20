import 'package:flutter/material.dart';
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

  //to store the active bottom bar index  
   int _activeIndex = 0;

   //trigger when bottom bar item is clicked 
   void onItemTapped(int i){
     setState(() {
        _activeIndex = i;
    });
   }

   //screen list
   final List<Widget> _screens = [
    UserHome(),
    UserBookings(),
    UserInbox(),
    UserProfile()
   ]; 

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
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
                onTap:(){
                 onItemTapped(0);
                }
              ),

            BottomNavTile(
                icon: Icons.calendar_month_rounded,
                size: 34,
                isActive: _activeIndex == 1,
                onTap:(){
                 onItemTapped(1);
                }
              ),

            BottomNavTile(
                icon: Icons.chat_bubble_rounded,
                size: 32,
                isActive: _activeIndex == 2,
                onTap:(){
                  onItemTapped(2);
                }
              ),
  
           BottomNavTile(
                icon: Icons.person,
                size: 34,
                isActive: _activeIndex == 3,
                onTap:(){
                  onItemTapped(3);
                }
              ),]
          ),
      ),
    );
  }
}

class BottomNavTile extends StatelessWidget {
  const BottomNavTile({
    super.key,
    required this.isActive,
    required  this.onTap,
    required this.icon,
    required this.size
  });

  final bool isActive;
  final Function() onTap;
  final IconData icon;
  final double size;
  

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(icon,
      size: size ,
      color:isActive? AppColors.primaryColor : AppColors.ash,
      ),
    );
  }
}
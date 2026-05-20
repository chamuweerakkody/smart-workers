import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/helpers/navigate.dart';
import 'package:smart_workers/screens/user_screens/about_services/service_providers_list.dart';
import 'package:smart_workers/screens/user_screens/user_notifications/user_notifications.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class UserHome extends StatefulWidget {
  const UserHome({super.key});

  @override
  State<UserHome> createState() => _UserHomeState();
}

class _UserHomeState extends State<UserHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 7),
          child: Column(
            children: [
              Row(
                children: [
                  SizedBox(width: 10),
                  CustomText(
                    "Hello, User!",
                    color: AppColors.darkBrown,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
          
                  SizedBox(width: 200),
          
                  InkWell(
                    onTap: () {
                      Navigate.navigateTo(context, UserNotifications());
                    },
                    child: Icon(
                      Icons.notifications_rounded,
                      size: 32,
                      color: AppColors.darkBrown,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.darkBrown,
                  borderRadius: BorderRadius.circular(100),
                ),
                width: 400,
          
                child: TextField(
                  obscureText: false,
          
                  decoration: InputDecoration(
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
                    hintStyle: TextStyle(color: AppColors.beige),
                  ),
                ),
              ),
              SizedBox(height: 20),
          
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 19,
                    mainAxisSpacing: 35,
                  ),
                  itemCount: 15,
                  itemBuilder: (context, index) {
                    return ServiceTile();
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
  const ServiceTile({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigate.navigateTo(context, ServiceProvidersList());
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.beige,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Image.asset("assets/icons/gardner.png",
            height: 100,
            width: 100),
           
            

            Container(
              height: 38,
              decoration: BoxDecoration(
                color: AppColors.darkBrown,
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(8), bottomRight: Radius.circular(8)),
              ),
              child: Center(
                child: CustomText(
                  "Gardner",
                  color: AppColors.beige,),
              )
            ),
          ],
        ),
      ),
    );
  }
}

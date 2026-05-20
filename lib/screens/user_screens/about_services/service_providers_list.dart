import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/screens/user_screens/about_services/widgets/service_providers_list_card.dart';
import 'package:smart_workers/screens/user_screens/about_services/widgets/service_providers_list_screen_header.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ServiceProvidersList extends StatefulWidget {
  const ServiceProvidersList({super.key});

  @override
  State<ServiceProvidersList> createState() => _ServiceProvidersListState();
}

class _ServiceProvidersListState extends State<ServiceProvidersList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            ServiceProvidersListScreenHeader(text: "Gardner"),
            Expanded(
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.beige,
                  borderRadius: BorderRadius.circular(8)
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      "Our verified professionals provide top-tier gardeners care, ensuring quality results and reliability. From routine maintenance to specialized projects, get the help you need today.",
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 30),
                    Container(
                decoration: BoxDecoration(
                  color: AppColors.beige,
                  borderRadius: BorderRadius.circular(100),
                  border: BoxBorder.all(color: AppColors.primaryColor),
                  
                ),
                width: 400,
                height: 50,
          
                child: TextField(
                  obscureText: false,
          
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide: BorderSide(color: AppColors.beige),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(100),
                      borderSide: BorderSide(color: AppColors.beige),
                    ),
                    prefixIcon: Icon(
                      Icons.location_pin,
                      color: AppColors.primaryColor,
                    ),
                    label: CustomText(
                      "Search by location",
                      color: AppColors.primaryColor,
                    ),
                    
          
                    
                  ),
                ),
              ),

              SizedBox(height: 30),
                    CustomText(
                      "Available Specialists",
                      color: AppColors.darkBrown,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      ),
                    SizedBox(height: 10),
                    Expanded(
                      child: ListView.separated(itemBuilder: (context, index){
                        return  ServiceProvidersListCard();
                      }, 
                      separatorBuilder: (context, index){
                        return SizedBox(height: 5);
                      }, itemCount: 11),
                    )
                    
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

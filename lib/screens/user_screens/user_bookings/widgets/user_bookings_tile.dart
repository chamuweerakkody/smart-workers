import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class UserBookingsTile extends StatelessWidget {
  const UserBookingsTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.beige,
        border: BoxBorder.all(color: AppColors.darkBrown),
        borderRadius: BorderRadius.circular(12)
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset("assets/icons/profile.png", height: 100, width: 100),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          "John Silva ",
                          fontSize: 18,
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.star_rounded,
                              color: Colors.yellow,),
                            CustomText(
                          "4.8 ",
                          fontSize: 18,
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),                            
                          ],
                        )
                      ],
                    ),

                    CustomText(
                      "Gardner",
                      fontSize: 14,
                      color: AppColors.ash,
                      fontWeight: FontWeight.bold,
                    ),

                    Divider(color: AppColors.primaryColor, thickness: 1),

                    BookingInfoRow(icon: Icons.location_on_outlined, text: "Galle"),
                    BookingInfoRow(icon: Icons.calendar_today_outlined, text: "1 Oct, 10:00 AM"),
                    BookingInfoRow(icon: Icons.payments_outlined, text: "Rs. 1,000.00"),
                   
                  ],
                ),
              ),
            ],
          ),
          Divider(
            color: AppColors.primaryColor,
            thickness: 1,
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              StatusCard(borderColor: Colors.orange, textColor: Colors.orange, status: "Pending",),

              CancelButton(),

              
            ],
          )
        ],
      ),
    );
  }
}

class CancelButton extends StatelessWidget {
  const CancelButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){},
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.red,
          border: Border.all(color: Colors.red),
          borderRadius: BorderRadius.circular(8)
        ),
        child: CustomText(
          "Cancel Booking",
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
          ),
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
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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

class BookingInfoRow extends StatelessWidget {
  const BookingInfoRow({
    required this.icon,
     required this.text,
    super.key,
  });

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
       Icon(
          icon,
          size: 16,
          color: AppColors.primaryColor,
        ),
    
        SizedBox(width: 8),
    
          CustomText(
          text,
          fontSize: 14,
          color: AppColors.primaryColor,
          fontWeight: FontWeight.bold,
          ),
          
      ],
    );
  }
}




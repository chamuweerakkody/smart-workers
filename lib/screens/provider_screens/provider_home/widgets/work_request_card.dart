import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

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

class WorkRequestCard extends StatelessWidget {
  final Map<String, dynamic> booking;
  final VoidCallback onAccept;

  const WorkRequestCard({
    required this.booking,
    required this.onAccept,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final service = booking['service_name'] ?? 'Garden Care';
    final customer = booking['customer_name'] ?? 'Chamudi Weerakkody';
    final phone = booking['customer_phone'] ?? '0712345678';
    final date = booking['booking_date'] ?? 'May 10, 2026';
    final time = booking['booking_time'] ?? '10:30 AM';
    final rawPayment = booking['total_payment'] ?? 'Rs. 1000';
    final basePay = (booking['base_payment'] as num?)?.toDouble() ?? 0.0;
    String payment;
    if (basePay > 0) {
      final suffix = rawPayment.contains('(') ? " (${rawPayment.split('(').sublist(1).join('(')}" : "";
      payment = "Rs. ${basePay.toStringAsFixed(2)}$suffix";
    } else {
      payment = formatProviderPayment(rawPayment);
    }
    var address = booking['address'] ?? 'No address provided';
    if (address.contains(': ')) {
      final parts = address.split(': ');
      if (parts.length > 1) {
        address = parts.sublist(1).join(': ');
      }
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
          color: AppColors.beige,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
                color: AppColors.ash.withOpacity(0.3),
                offset: const Offset(0, 0),
                blurRadius: 4)
          ]),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      service,
                      color: AppColors.darkBrown,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    const SizedBox(height: 4),
          
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.person,
                          color: AppColors.ash,
                          size: 14,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: CustomText(
                            customer,
                            fontSize: 13,
                            color: AppColors.ash,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      ],
                    ),
          
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.phone_android_rounded,
                          color: AppColors.ash,
                          size: 14,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: CustomText(
                            phone,
                            fontSize: 13,
                            color: AppColors.ash,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.calendar_today_rounded,
                          color: AppColors.ash,
                          size: 14,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: CustomText(
                            date,
                            fontSize: 13,
                            color: AppColors.ash,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      ],
                    ),
          
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.access_time_rounded,
                          color: AppColors.ash,
                          size: 14,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: CustomText(
                            time,
                            fontSize: 13,
                            color: AppColors.ash,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.location_on_rounded,
                          color: AppColors.ash,
                          size: 14,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: CustomText(
                            address,
                            fontSize: 13,
                            color: AppColors.ash,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(width: 10),
              CustomText(
                payment,
                color: Colors.green,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              )
            ],
          ),

          const SizedBox(height: 15),
          CustomButton(
              containerColor: AppColors.primaryColor,
              color: AppColors.beige,
              text: "Accept Request",
              onTap: onAccept
          )
        ],
      ),
    );
  }
}
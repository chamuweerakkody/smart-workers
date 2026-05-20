import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/custom_textfield.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/widgets/profile_tile_screen_header.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class PayoutSettingsScreen extends StatefulWidget {
  const PayoutSettingsScreen({super.key});

  @override
  State<PayoutSettingsScreen> createState() => _PayoutSettingsScreenState();
}

class _PayoutSettingsScreenState extends State<PayoutSettingsScreen> {
  final TextEditingController _bankNameController = TextEditingController(text: "Commercial Bank");
  final TextEditingController _cardHolderController = TextEditingController(text: "J. H. Silva");
  final TextEditingController _cardTypeController = TextEditingController(text: "Visa");
  final TextEditingController _cardNumberController = TextEditingController(text: "4321 5678 9012 3456");
  final TextEditingController _expiryController = TextEditingController(text: "12/29");
  final TextEditingController _cvvController = TextEditingController(text: "321");

  bool isEditing = false;

  @override
  void dispose() {
    _bankNameController.dispose();
    _cardHolderController.dispose();
    _cardTypeController.dispose();
    _cardNumberController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              ProfileTileScreenHeader(text: "Payout Settings"),
              SizedBox(height: 15),

              Container(
                padding: EdgeInsets.all(20),
                margin: EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: AppColors.beige,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      "Local Wallet Balance",
                      color: AppColors.primaryColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ignore: deprecated_member_use
                          CustomText("Total Earned", fontSize: 14, color: AppColors.beige.withOpacity(0.7)),
                          SizedBox(height: 4),
                          CustomText("12,500 LKR", fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.beige),
                        ],
                      ),
                    ),

                    SizedBox(height: 25),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText("Payout Card", fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primaryColor),
                        IconButton(
                          icon: Icon(isEditing ? Icons.check_circle : Icons.edit, color: AppColors.primaryColor),
                          onPressed: () {
                            setState(() {
                              isEditing = !isEditing;
                            });
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: 10),

                    if (!isEditing) ...[
                      cardDetailTile(Icons.account_balance, "Bank Name", _bankNameController.text),
                      Row(
                        children: [
                          Expanded(child: cardDetailTile(Icons.person, "Cardholder Name", _cardHolderController.text)),
                          Expanded(child: cardDetailTile(Icons.credit_card_rounded, "Card Type", _cardTypeController.text)),
                        ],
                      ),
                      cardDetailTile(Icons.credit_card, "Card Number", _cardNumberController.text),
                      Row(
                        children: [
                          Expanded(child: cardDetailTile(Icons.calendar_today_rounded, "Expiry Date", _expiryController.text)),
                          Expanded(child: cardDetailTile(Icons.lock, "CVV", "***")),
                        ],
                      ),
                    ] else ...[
                      CustomTextField(
                        controller: _bankNameController,
                        hintText: "e.g., Commercial Bank",
                        labelText: "Bank Name",
                        color: AppColors.primaryColor,
                        containerColor: AppColors.beige,
                        icon: Icons.account_balance,
                      ),
                      SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: CustomTextField(
                              controller: _cardHolderController,
                              hintText: "Enter name on card",
                              labelText: "Cardholder Name",
                              color: AppColors.primaryColor,
                              containerColor: AppColors.beige,
                              icon: Icons.person,
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: CustomTextField(
                              controller: _cardTypeController,
                              hintText: "e.g., Visa",
                              labelText: "Card Type",
                              color: AppColors.primaryColor,
                              containerColor: AppColors.beige,
                              icon: Icons.credit_card_off_outlined,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      CustomTextField(
                        controller: _cardNumberController,
                        hintText: "0000 0000 0000 0000",
                        labelText: "Card Number",
                        color: AppColors.primaryColor,
                        containerColor: AppColors.beige,
                        icon: Icons.credit_card,
                      ),
                      SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: CustomTextField(
                              controller: _expiryController,
                              hintText: "MM/YY",
                              labelText: "Expiry Date",
                              color: AppColors.primaryColor,
                              containerColor: AppColors.beige,
                              icon: Icons.calendar_month,
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: CustomTextField(
                              controller: _cvvController,
                              hintText: "123",
                              labelText: "CVV",
                              color: AppColors.primaryColor,
                              containerColor: AppColors.beige,
                              icon: Icons.lock,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Center(
                        child: CustomButton(
                          text: "Save Card Details",
                          onTap: () {
                            setState(() {
                              isEditing = false;
                            });
                          },
                          color: AppColors.beige,
                          containerColor: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget cardDetailTile(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 22, color: AppColors.ash),
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(label, fontSize: 13, color: AppColors.ash),
              SizedBox(height: 2),
              CustomText(value, fontSize: 16, color: AppColors.primaryColor, fontWeight: FontWeight.w500),
            ],
          ),
        ],
      ),
    );
  }
}
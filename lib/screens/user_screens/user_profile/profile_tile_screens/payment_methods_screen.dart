import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/custom_textfield.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/widgets/payment_methods_tile.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/widgets/profile_tile_screen_header.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  final TextEditingController _cardTitleController = TextEditingController();
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _cardHolderController = TextEditingController();
  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();

  List<Map<String, String>> savedCardDetails = [];
  int selectedIndex = 0;

  void showPaymentMethodBottomSheet({int? index}) {
    bool isEdit = index != null;

    if (isEdit) {
      _cardTitleController.text = savedCardDetails[index]["cardType"]!;
      _cardNumberController.text = savedCardDetails[index]["cardNumber"]!;
      _cardHolderController.text = savedCardDetails[index]["cardHolder"] ?? "";
      _expiryController.text = savedCardDetails[index]["expiry"] ?? "";
    } else {
      _cardTitleController.clear();
      _cardNumberController.clear();
      _cardHolderController.clear();
      _expiryController.clear();
      _cvvController.clear();
    }

    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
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
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextField(
                controller: _cardHolderController,
                hintText: "Cardholder Name",
                labelText: "Cardholder Name",
                containerColor: AppColors.beige,
                color: AppColors.primaryColor,
              ),
              const SizedBox(height: 10),
              CustomTextField(
                controller: _cardTitleController,
                hintText: "Card Type (e.g. Visa)",
                labelText: "Card Type",
                containerColor: AppColors.beige,
                color: AppColors.primaryColor,
              ),
              const SizedBox(height: 10),
              CustomTextField(
                controller: _cardNumberController,
                hintText: "Card Number",
                labelText: "Card Number",
                containerColor: AppColors.beige,
                color: AppColors.primaryColor,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: _expiryController,
                      hintText: "MM/YY",
                      labelText: "Expiry",
                      containerColor: AppColors.beige,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: CustomTextField(
                      controller: _cvvController,
                      hintText: "123",
                      labelText: "CVV",
                      containerColor: AppColors.beige,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              CustomButton(
                text: isEdit ? "Save Changes" : "Save Payment Method",
                onTap: () {
                  if (_cardTitleController.text.isEmpty ||
                      _cardNumberController.text.isEmpty) {return;}
                  
                  String cleanNumber = _cardNumberController.text.replaceAll(' ', '');
                  String displayLastFour = cleanNumber.length > 4 
                      ? cleanNumber.substring(cleanNumber.length - 4) 
                      : cleanNumber;

                  var data = {
                    "cardType": _cardTitleController.text,
                    "cardNumber": "**** **** **** $displayLastFour", 
                    "cardHolder": _cardHolderController.text,
                    "expiry": _expiryController.text,
                  };

                  setState(() {
                    if (isEdit) {
                      savedCardDetails[index] = data;
                    } else {
                      savedCardDetails.add(data);
                    }
                  });

                  Navigator.pop(context, data);
                },
                color: AppColors.beige,
                containerColor: AppColors.primaryColor,
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            ProfileTileScreenHeader(text: "Payment Methods"),
            Expanded(
              child: savedCardDetails.isEmpty
                  ? Center(
                      child: CustomText("No Saved Payment Methods",
                          color: AppColors.beige,
                          fontSize: 18,
                          fontWeight: FontWeight.bold))
                  : ListView.separated(
                      padding:  EdgeInsets.only(top: 10),
                      itemCount: savedCardDetails.length,
                      separatorBuilder: (context, index) =>
                           SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        return PaymentMethodsTile(
                          cardType: savedCardDetails[index]["cardType"]!,
                          cardNumber: savedCardDetails[index]["cardNumber"]!,
                          cardHolder: savedCardDetails[index]["cardHolder"] ?? "",
                          expiryDate: savedCardDetails[index]["expiry"] ?? "",
                          isSelected: selectedIndex == index,
                          onTap: () => setState(() => selectedIndex = index),
                          onDelete: () {
                            setState(() {
                              savedCardDetails.removeAt(index);
                              if (selectedIndex >= savedCardDetails.length) {
                                selectedIndex = 0;
                              }
                            });
                          },
                          onEdit: () =>
                              showPaymentMethodBottomSheet(index: index),
                        );
                      },
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: FloatingActionButton.extended(
                backgroundColor: AppColors.beige,
                icon: Icon(Icons.add_rounded, color: AppColors.primaryColor),
                label: CustomText("Add New Payment Method",
                    color: AppColors.primaryColor, fontWeight: FontWeight.bold),
                onPressed: () => showPaymentMethodBottomSheet(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
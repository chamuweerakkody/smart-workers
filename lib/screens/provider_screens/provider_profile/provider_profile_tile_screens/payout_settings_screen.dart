import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/custom_textfield.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/helpers/snack_bar.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/widgets/profile_tile_screen_header.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class PayoutSettingsScreen extends StatefulWidget {
  const PayoutSettingsScreen({super.key});

  @override
  State<PayoutSettingsScreen> createState() => _PayoutSettingsScreenState();
}

class _PayoutSettingsScreenState extends State<PayoutSettingsScreen> {
  final TextEditingController _bankNameController = TextEditingController();
  final TextEditingController _cardHolderController = TextEditingController();
  final TextEditingController _cardTypeController = TextEditingController();
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();

  bool isEditing = false;
  bool isLoading = true;
  double totalEarned = 0.0;

  @override
  void initState() {
    super.initState();
    _loadPayoutData();
  }

  void _loadPayoutData() async {
    final profile = await DatabaseHelper.instance.getWorkerProfile(SessionManager.userId);
    final bookings = await DatabaseHelper.instance.getBookingsForWorker(SessionManager.userId, 'ALL');

    double earnedSum = 0.0;
    for (var b in bookings) {
      final status = b['status'] ?? 'PENDING';
      if (status == 'COMPLETED') {
        final totalPayment = b['total_payment'] ?? '';
        // Only Card payments are counted towards the electronic payout balance (Cash is in-hand)
        if (totalPayment.toString().contains('Card')) {
          final basePay = (b['base_payment'] as num?)?.toDouble() ?? 0.0;
          final providerFee = (b['provider_fee'] as num?)?.toDouble() ?? 0.0;
          earnedSum += basePay - providerFee;
        }
      }
    }

    if (profile != null) {
      _bankNameController.text = profile['bank_name'] ?? '';
      _cardHolderController.text = profile['card_holder'] ?? '';
      _cardTypeController.text = profile['card_type'] ?? '';
      _cardNumberController.text = profile['card_number'] ?? '';
      _expiryController.text = profile['expiry_date'] ?? '';
      _cvvController.text = profile['cvv'] ?? '';
    }

    if (!mounted) return;
    setState(() {
      totalEarned = earnedSum;
      isLoading = false;
    });
  }

  void _saveBankDetails() async {
    final bankName = _bankNameController.text.trim();
    final cardHolder = _cardHolderController.text.trim();
    final cardType = _cardTypeController.text.trim();
    final cardNumber = _cardNumberController.text.trim();
    final expiryDate = _expiryController.text.trim();
    final cvv = _cvvController.text.trim();

    if (bankName.isEmpty || cardHolder.isEmpty || cardType.isEmpty || cardNumber.isEmpty || expiryDate.isEmpty || cvv.isEmpty) {
      SnackBarr.showSnackBar(
        context,
        "Please fill in all details.",
        type: AnimatedSnackBarType.warning,
      );
      return;
    }
    if (expiryDate.length != 5 || !expiryDate.contains('/')) {
      SnackBarr.showSnackBar(
        context,
        "Expiry must be in MM/YY format.",
        type: AnimatedSnackBarType.warning,
      );
      return;
    }
    final monthStr = expiryDate.split('/')[0];
    final monthVal = int.tryParse(monthStr);
    if (monthVal == null || monthVal < 1 || monthVal > 12) {
      SnackBarr.showSnackBar(
        context,
        "Expiry month must be between 01 and 12.",
        type: AnimatedSnackBarType.warning,
      );
      return;
    }
    if (cardNumber.length != 16) {
      SnackBarr.showSnackBar(
        context,
        "Card number must be exactly 16 digits.",
        type: AnimatedSnackBarType.warning,
      );
      return;
    }

    if (cvv.length != 3) {
      SnackBarr.showSnackBar(
        context,
        "CVV must be exactly 3 digits.",
        type: AnimatedSnackBarType.warning,
      );
      return;
    }

    await DatabaseHelper.instance.updateWorkerBankDetails(
      userId: SessionManager.userId,
      bankName: bankName,
      cardHolder: cardHolder,
      cardType: cardType,
      cardNumber: cardNumber,
      expiryDate: expiryDate,
      cvv: cvv,
    );

    if (!mounted) return;
    setState(() {
      isEditing = false;
    });

    SnackBarr.showSnackBar(
      context,
      "Payout bank details updated successfully!",
      type: AnimatedSnackBarType.success,
    );
    _loadPayoutData();
  }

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
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Column(
                  children: [
                    const ProfileTileScreenHeader(text: "Payout Settings"),
                    const SizedBox(height: 15),

                    Container(
                      padding: const EdgeInsets.all(20),
                      margin: const EdgeInsets.symmetric(horizontal: 15),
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
                          const SizedBox(height: 10),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.primaryColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  "Total Earned",
                                  fontSize: 14,
                                  color: AppColors.beige.withOpacity(0.7),
                                ),
                                const SizedBox(height: 4),
                                CustomText(
                                  "${totalEarned.toStringAsFixed(2)} LKR",
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.beige,
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 25),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomText(
                                "Payout Card",
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryColor,
                              ),
                              IconButton(
                                icon: Icon(
                                  isEditing ? Icons.check_circle : Icons.edit,
                                  color: AppColors.primaryColor,
                                ),
                                onPressed: () {
                                  if (isEditing) {
                                    _saveBankDetails();
                                  } else {
                                    setState(() {
                                      isEditing = true;
                                    });
                                  }
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),

                          if (!isEditing) ...[
                            _bankNameController.text.isEmpty
                                ? Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 20),
                                    child: Center(
                                      child: CustomText(
                                        "No payout settings configured. Please enter bank details.",
                                        color: AppColors.ash,
                                        fontSize: 14,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  )
                                : Column(
                                    children: [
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
                            const SizedBox(height: 12),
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
                                const SizedBox(width: 10),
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
                            const SizedBox(height: 12),
                            CustomTextField(
                              controller: _cardNumberController,
                              hintText: "0000 0000 0000 0000",
                              labelText: "Card Number",
                              color: AppColors.primaryColor,
                              containerColor: AppColors.beige,
                              icon: Icons.credit_card,
                              keyboardType: TextInputType.number,
                              maxLength: 16,
                              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                            ),
                            const SizedBox(height: 12),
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
                                const SizedBox(width: 10),
                                Expanded(
                                  child: CustomTextField(
                                    controller: _cvvController,
                                    hintText: "123",
                                    labelText: "CVV",
                                    color: AppColors.primaryColor,
                                    containerColor: AppColors.beige,
                                    icon: Icons.lock,
                                    keyboardType: TextInputType.number,
                                    maxLength: 3,
                                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Center(
                              child: CustomButton(
                                text: "Save Card Details",
                                onTap: _saveBankDetails,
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
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 22, color: AppColors.ash),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(label, fontSize: 13, color: AppColors.ash),
              const SizedBox(height: 2),
              CustomText(value.isEmpty ? "Not configured" : value, fontSize: 16, color: AppColors.primaryColor, fontWeight: FontWeight.w500),
            ],
          ),
        ],
      ),
    );
  }
}
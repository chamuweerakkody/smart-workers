import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/custom_textfield.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/helpers/snack_bar.dart';
import 'package:smart_workers/database/database_helper.dart';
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

  List<Map<String, dynamic>> savedCardDetails = [];
  int selectedIndex = 0;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCards();
  }

  void _loadCards() async {
    final list = await DatabaseHelper.instance.getCardsForUser(SessionManager.userId);
    if (!mounted) return;
    setState(() {
      savedCardDetails = list;
      isLoading = false;
    });
  }

  @override
  void dispose() {
    _cardTitleController.dispose();
    _cardNumberController.dispose();
    _cardHolderController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  void showPaymentMethodBottomSheet({int? index}) {
    bool isEdit = index != null;

    if (isEdit) {
      _cardTitleController.text = savedCardDetails[index]["card_type"] ?? '';
      _cardNumberController.text = savedCardDetails[index]["card_number"] ?? '';
      _cardHolderController.text = savedCardDetails[index]["card_holder"] ?? "";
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
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
            decoration: BoxDecoration(
              color: AppColors.beige,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomText(
                  isEdit ? "Edit Payment Method" : "Add New Payment Method",
                  color: AppColors.primaryColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 15),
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
                  keyboardType: TextInputType.number,
                  maxLength: 16,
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
                        keyboardType: TextInputType.number,
                        maxLength: 3,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                CustomButton(
                  text: isEdit ? "Save Changes" : "Save Payment Method",
                  onTap: () async {
                    final holder = _cardHolderController.text.trim();
                    final type = _cardTitleController.text.trim();
                    final number = _cardNumberController.text.trim();
                    final exp = _expiryController.text.trim();
                    final c = _cvvController.text.trim();

                    if (holder.isEmpty || type.isEmpty || number.isEmpty || exp.isEmpty || c.isEmpty) {
                      SnackBarr.showSnackBar(context, "Please fill in all card details.", type: AnimatedSnackBarType.warning);
                      return;
                    }
                    if (exp.length != 5 || !exp.contains('/')) {
                      SnackBarr.showSnackBar(context, "Expiry must be in MM/YY format.", type: AnimatedSnackBarType.warning);
                      return;
                    }
                    final monthStr = exp.split('/')[0];
                    final monthVal = int.tryParse(monthStr);
                    if (monthVal == null || monthVal < 1 || monthVal > 12) {
                      SnackBarr.showSnackBar(context, "Expiry month must be between 01 and 12.", type: AnimatedSnackBarType.warning);
                      return;
                    }
                    if (number.length != 16 || !RegExp(r'^\d{16}$').hasMatch(number)) {
                      SnackBarr.showSnackBar(context, "Card number must hold exactly 16 digits.", type: AnimatedSnackBarType.warning);
                      return;
                    }

                    if (c.length != 3 || !RegExp(r'^\d{3}$').hasMatch(c)) {
                      SnackBarr.showSnackBar(context, "CVV must hold exactly 3 digits.", type: AnimatedSnackBarType.warning);
                      return;
                    }

                    if (isEdit) {
                      final cardId = savedCardDetails[index]['id'];
                      if (cardId != null) {
                        final db = await DatabaseHelper.instance.database;
                        await db.update('user_cards', {
                          'card_holder': holder,
                          'card_type': type,
                          'card_number': number,
                          'expiry': exp,
                          'cvv': c,
                        }, where: 'id = ?', whereArgs: [cardId]);
                      }
                    } else {
                      await DatabaseHelper.instance.addCard({
                        'user_id': SessionManager.userId,
                        'card_holder': holder,
                        'card_type': type,
                        'card_number': number,
                        'expiry': exp,
                        'cvv': c,
                      });
                    }

                    if (!mounted) return;
                    Navigator.pop(context);
                    SnackBarr.showSnackBar(context, "Card details saved successfully!", type: AnimatedSnackBarType.success);
                    _loadCards();
                  },
                  color: AppColors.beige,
                  containerColor: AppColors.primaryColor,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _deleteCard(int cardId) async {
    await DatabaseHelper.instance.deleteCard(cardId);
    SnackBarr.showSnackBar(context, "Payment method removed.", type: AnimatedSnackBarType.info);
    _loadCards();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            const ProfileTileScreenHeader(text: "Payment Methods"),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : savedCardDetails.isEmpty
                      ? Center(
                          child: CustomText(
                            "No Saved Payment Methods",
                            color: AppColors.beige,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.only(top: 10),
                          itemCount: savedCardDetails.length,
                          separatorBuilder: (context, index) => const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final card = savedCardDetails[index];
                            final cardId = card['id'];

                            return PaymentMethodsTile(
                              cardType: card["card_type"] ?? 'Visa',
                              cardNumber: card["card_number"] ?? '',
                              cardHolder: card["card_holder"] ?? '',
                              expiryDate: card["expiry"] ?? '',
                              isSelected: selectedIndex == index,
                              onTap: () => setState(() => selectedIndex = index),
                              onDelete: () {
                                if (cardId != null) {
                                  _deleteCard(cardId);
                                }
                              },
                              onEdit: () => showPaymentMethodBottomSheet(index: index),
                            );
                          },
                        ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: FloatingActionButton.extended(
                backgroundColor: AppColors.beige,
                icon: Icon(Icons.add_rounded, color: AppColors.primaryColor),
                label: CustomText(
                  "Add New Payment Method",
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
                onPressed: () => showPaymentMethodBottomSheet(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
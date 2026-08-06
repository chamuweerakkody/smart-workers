import 'dart:io';
import 'package:flutter/material.dart';
import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:intl/intl.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/helpers/rating_bar.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/helpers/snack_bar.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/screens/user_screens/user_chat/user_chat.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class UserBookingsTile extends StatefulWidget {
  final Map<String, dynamic> booking;
  final VoidCallback onCancel;
  final VoidCallback onReviewSubmitted;

  const UserBookingsTile({
    required this.booking,
    required this.onCancel,
    required this.onReviewSubmitted,
    super.key,
  });

  @override
  State<UserBookingsTile> createState() => _UserBookingsTileState();
}

class _UserBookingsTileState extends State<UserBookingsTile> {
  bool _hasReviewed = false;
  bool _loadingReviewStatus = true;

  @override
  void initState() {
    super.initState();
    _checkReviewStatus();
  }

  void _checkReviewStatus() async {
    final bookingId = widget.booking['id'];
    if (bookingId != null) {
      final db = await DatabaseHelper.instance.database;
      final result = await db.query('reviews', where: 'booking_id = ?', whereArgs: [bookingId]);
      if (mounted) {
        setState(() {
          _hasReviewed = result.isNotEmpty;
          _loadingReviewStatus = false;
        });
      }
    } else {
      if (mounted) {
        setState(() {
          _loadingReviewStatus = false;
        });
      }
    }
  }

  void _showReviewDialog(BuildContext context) {
    double selectedRating = 5.0;
    final TextEditingController reviewTextController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.beige,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: CustomText(
            "Rate & Review Specialist",
            color: AppColors.primaryColor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
          content: StatefulBuilder(
            builder: (context, setDialogState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    "How was your experience?",
                    color: AppColors.ash,
                    fontSize: 14,
                  ),
                  const SizedBox(height: 10),
                  Center(
                    child: CommonRatingBar(
                      initialRating: selectedRating,
                      itemSize: 30,
                      onRatingUpdate: (rating) {
                        setDialogState(() {
                          selectedRating = rating;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: reviewTextController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: "Write your review here...",
                      hintStyle: TextStyle(color: AppColors.ash.withOpacity(0.7)),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.primaryColor),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.ash),
                      ),
                    ),
                    style: TextStyle(color: AppColors.primaryColor),
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: CustomText("Cancel", color: AppColors.ash, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () async {
                final reviewText = reviewTextController.text.trim();
                if (reviewText.isEmpty) {
                  SnackBarr.showSnackBar(context, "Please enter review text.", type: AnimatedSnackBarType.warning);
                  return;
                }

                final reviewData = {
                  'booking_id': widget.booking['id'],
                  'user_id': SessionManager.userId,
                  'worker_id': widget.booking['worker_id'] ?? widget.booking['user_id'] ?? 2,
                  'rating': selectedRating,
                  'review_text': reviewText,
                  'customer_name': SessionManager.userName,
                  'timestamp': DateTime.now().millisecondsSinceEpoch,
                };

                await DatabaseHelper.instance.addReview(reviewData);

                if (!mounted) return;
                Navigator.pop(context);
                SnackBarr.showSnackBar(context, "Thank you for your feedback!", type: AnimatedSnackBarType.success);

                setState(() {
                  _hasReviewed = true;
                });
                widget.onReviewSubmitted();
              },
              child: CustomText("Submit", color: AppColors.primaryColor, fontWeight: FontWeight.bold),
            ),
          ],
        );
      },
    );
  }

  void _showPaymentDialog(BuildContext context) {
    List<Map<String, dynamic>> userCards = [];
    Map<String, dynamic>? selectedPaymentCard;
    bool firstLoad = true;
    final priceStr = widget.booking['total_payment'] ?? 'Rs. 0';
    // Extract numerical amount for dialog
    final numericOnly = priceStr.replaceAll('Rs.', '').replaceAll('Rs', '').replaceAll('LKR', '').split('(')[0].replaceAll(RegExp(r'[^0-9.]'), '').trim();
    final totalAmount = double.tryParse(numericOnly) ?? 0.0;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (sheetContext, setModalState) {
            if (firstLoad) {
              DatabaseHelper.instance.getCardsForUser(SessionManager.userId).then((list) {
                setModalState(() {
                  userCards = List<Map<String, dynamic>>.from(list);
                  firstLoad = false;
                  if (list.isNotEmpty) {
                    selectedPaymentCard = list.first;
                  }
                });
              });
            }

            return Container(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 20,
              ),
              decoration: BoxDecoration(
                color: AppColors.beige,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                border: Border.all(color: AppColors.primaryColor, width: 1.5),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 50,
                        height: 5,
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    CustomText(
                      "Pay for Completed Service",
                      color: AppColors.primaryColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    const SizedBox(height: 10),
                    CustomText(
                      "Amount to pay: $priceStr",
                      color: AppColors.ash,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    const SizedBox(height: 20),
                    CustomText(
                      "Select Payment Card",
                      color: AppColors.primaryColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    const SizedBox(height: 10),
                    if (userCards.isEmpty) ...[
                      Center(
                        child: Column(
                          children: [
                            CustomText(
                              "No saved payment methods.",
                              color: AppColors.ash,
                              fontSize: 13,
                            ),
                            const SizedBox(height: 5),
                            TextButton.icon(
                              onPressed: () => _showAddCardDialog(sheetContext, setModalState, userCards, (updatedCards, newCard) {
                                setModalState(() {
                                  userCards.clear();
                                  userCards.addAll(updatedCards);
                                  selectedPaymentCard = newCard;
                                });
                              }),
                              icon: Icon(Icons.add, color: AppColors.primaryColor),
                              label: CustomText("Add New Card", color: AppColors.primaryColor, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ] else ...[
                      SizedBox(
                        height: 50,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: userCards.length,
                          itemBuilder: (context, idx) {
                            final card = userCards[idx];
                            final isSelected = selectedPaymentCard?['id'] == card['id'];
                            final displayStr = "${card['card_type']} (**** ${card['card_number'].substring(card['card_number'].length - 4)})";

                            return GestureDetector(
                              onTap: () {
                                setModalState(() {
                                  selectedPaymentCard = card;
                                });
                              },
                              child: Container(
                                margin: const EdgeInsets.only(right: 8),
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: isSelected ? AppColors.primaryColor : Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: AppColors.primaryColor),
                                ),
                                child: Center(
                                  child: CustomText(
                                    displayStr,
                                    color: isSelected ? Colors.white : AppColors.primaryColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 10),
                      Center(
                        child: TextButton.icon(
                          onPressed: () => _showAddCardDialog(sheetContext, setModalState, userCards, (updatedCards, newCard) {
                            setModalState(() {
                              userCards.clear();
                              userCards.addAll(updatedCards);
                              selectedPaymentCard = newCard;
                            });
                          }),
                          icon: Icon(Icons.add, color: AppColors.primaryColor, size: 18),
                          label: CustomText("Add Different Card", color: AppColors.primaryColor, fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                    ],
                    const SizedBox(height: 25),
                    Center(
                      child: InkWell(
                        onTap: () async {
                          if (selectedPaymentCard == null) {
                            SnackBarr.showSnackBar(sheetContext, "Please add and select a payment card.", type: AnimatedSnackBarType.warning);
                            return;
                          }

                          // Show loading overlay
                          showDialog(
                            context: sheetContext,
                            barrierDismissible: false,
                            builder: (context) => Center(
                              child: Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: AppColors.beige,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryColor),
                                ),
                              ),
                            ),
                          );

                          // Simulate 1.5s delay
                          await Future.delayed(const Duration(milliseconds: 1500));

                          // Dismiss loading spinner
                          if (sheetContext.mounted) Navigator.pop(sheetContext);

                          final cardNumber = selectedPaymentCard!['card_number'] as String;
                          bool isSuccess = true;
                          if (cardNumber.contains('0000') || cardNumber.startsWith('0000')) {
                            isSuccess = false;
                          }

                          if (!isSuccess) {
                            if (sheetContext.mounted) {
                              _showPaymentStatusDialog(
                                context: sheetContext,
                                isSuccess: false,
                                amount: totalAmount,
                              );
                            }
                            return;
                          }

                          // Execute payment completion in SQLite
                          final updatedPayment = "$priceStr (Paid)";
                          await DatabaseHelper.instance.completeCardPayment(widget.booking['id'], updatedPayment);

                          if (sheetContext.mounted) {
                            _showPaymentStatusDialog(
                              context: sheetContext,
                              isSuccess: true,
                              amount: totalAmount,
                              onClosed: () {
                                Navigator.pop(sheetContext); // Close payment sheet
                                widget.onReviewSubmitted(); // Refresh parent widget state
                              },
                            );
                          }
                        },
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: AppColors.primaryColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: CustomText(
                              "Pay Rs. ${totalAmount.toStringAsFixed(2)} Now",
                              color: AppColors.beige,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showAddCardDialog(
    BuildContext sheetContext,
    StateSetter setModalState,
    List<Map<String, dynamic>> userCards,
    Function(List<Map<String, dynamic>> updatedCards, Map<String, dynamic> newCard) onCardAdded,
  ) {
    final TextEditingController holderController = TextEditingController();
    final TextEditingController numberController = TextEditingController();
    final TextEditingController expiryController = TextEditingController();
    final TextEditingController cvvController = TextEditingController();

    showModalBottomSheet(
      context: sheetContext,
      isScrollControlled: true,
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
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  "Add Credit / Debit Card",
                  color: AppColors.primaryColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: holderController,
                  style: TextStyle(color: AppColors.primaryColor),
                  decoration: const InputDecoration(
                    labelText: "Card Holder Name",
                    labelStyle: TextStyle(color: AppColors.ash),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: AppColors.primaryColor),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: numberController,
                  keyboardType: TextInputType.number,
                  maxLength: 16,
                  style: TextStyle(color: AppColors.primaryColor),
                  decoration: const InputDecoration(
                    labelText: "Card Number (16 Digits)",
                    labelStyle: TextStyle(color: AppColors.ash),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: AppColors.primaryColor),
                    ),
                    counterText: "",
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: expiryController,
                        style: TextStyle(color: AppColors.primaryColor),
                        decoration: const InputDecoration(
                          hintText: "MM/YY",
                          labelText: "Expiry Date",
                          labelStyle: TextStyle(color: AppColors.ash),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: AppColors.primaryColor),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: TextField(
                        controller: cvvController,
                        keyboardType: TextInputType.number,
                        maxLength: 3,
                        style: TextStyle(color: AppColors.primaryColor),
                        decoration: const InputDecoration(
                          labelText: "CVV",
                          labelStyle: TextStyle(color: AppColors.ash),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: AppColors.primaryColor),
                          ),
                          counterText: "",
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                Center(
                  child: InkWell(
                    onTap: () async {
                      final holder = holderController.text.trim();
                      final number = numberController.text.trim();
                      final expiry = expiryController.text.trim();
                      final cvv = cvvController.text.trim();

                      if (holder.isEmpty || number.isEmpty || expiry.isEmpty || cvv.isEmpty) {
                        SnackBarr.showSnackBar(context, "Please fill in all card details.", type: AnimatedSnackBarType.warning);
                        return;
                      }
                      if (expiry.length != 5 || !expiry.contains('/')) {
                        SnackBarr.showSnackBar(context, "Expiry must be in MM/YY format.", type: AnimatedSnackBarType.warning);
                        return;
                      }
                      final monthStr = expiry.split('/')[0];
                      final monthVal = int.tryParse(monthStr);
                      if (monthVal == null || monthVal < 1 || monthVal > 12) {
                        SnackBarr.showSnackBar(context, "Expiry month must be between 01 and 12.", type: AnimatedSnackBarType.warning);
                        return;
                      }
                      if (number.length != 16) {
                        SnackBarr.showSnackBar(context, "Card number must hold exactly 16 digits.", type: AnimatedSnackBarType.warning);
                        return;
                      }
                      if (cvv.length != 3) {
                        SnackBarr.showSnackBar(context, "CVV must hold exactly 3 digits.", type: AnimatedSnackBarType.warning);
                        return;
                      }

                      final newCardMap = {
                        'user_id': SessionManager.userId,
                        'card_holder': holder,
                        'card_number': number,
                        'expiry': expiry,
                        'cvv': cvv,
                        'card_type': number.startsWith('4') ? 'Visa' : 'Mastercard',
                      };

                      final newId = await DatabaseHelper.instance.addCard(newCardMap);
                      final completeCard = {
                        'id': newId,
                        'user_id': SessionManager.userId,
                        'card_holder': holder,
                        'card_number': number,
                        'expiry': expiry,
                        'cvv': cvv,
                        'card_type': number.startsWith('4') ? 'Visa' : 'Mastercard',
                      };

                      final list = await DatabaseHelper.instance.getCardsForUser(SessionManager.userId);
                      onCardAdded(list, completeCard);
                      if (context.mounted) {
                        Navigator.pop(context);
                        SnackBarr.showSnackBar(sheetContext, "Payment card added successfully!", type: AnimatedSnackBarType.success);
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: CustomText("Save Card", color: AppColors.beige, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showPaymentStatusDialog({
    required BuildContext context,
    required bool isSuccess,
    required double amount,
    VoidCallback? onClosed,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.beige,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.primaryColor, width: 2),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isSuccess ? Colors.green.shade50 : Colors.red.shade50,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSuccess ? Colors.green : Colors.red,
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    isSuccess ? Icons.check_circle_rounded : Icons.error_outline_rounded,
                    color: isSuccess ? Colors.green : Colors.red,
                    size: 50,
                  ),
                ),
                const SizedBox(height: 20),
                CustomText(
                  isSuccess ? "Payment Successful!" : "Payment Failed",
                  color: AppColors.primaryColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 15),
                CustomText(
                  isSuccess
                      ? "Your payment of Rs. ${amount.toStringAsFixed(2)} was processed successfully! You can now submit your rating and review."
                      : "We were unable to process your payment of Rs. ${amount.toStringAsFixed(2)} using this card. Please check your balance or try a different card.",
                  color: AppColors.primaryColor.withOpacity(0.8),
                  fontSize: 14,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Center(
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(dialogContext); // Close dialog
                      if (onClosed != null) {
                        onClosed();
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: CustomText(isSuccess ? "Great!" : "Try Again", color: AppColors.beige, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  bool _canCancelBooking(String bookingDate, String bookingTime) {
    try {
      final startStr = bookingTime.split(' - ')[0].trim();
      final date = DateFormat('dd MMM yyyy').parse(bookingDate);
      final time = DateFormat('hh:mm a').parse(startStr);
      final bookingStart = DateTime(date.year, date.month, date.day, time.hour, time.minute);
      final now = DateTime.now();
      return bookingStart.isAfter(now) && bookingStart.difference(now).inHours >= 24;
    } catch (e) {
      return true;
    }
  }

  void _showPaymentInvoiceDialog(BuildContext context, String serviceName, String dateTimeStr, String totalPaymentStr) {
    String amountStr = totalPaymentStr;
    String method = "Unknown";
    String statusLabel = "Pending / Unpaid";
    Color statusColor = Colors.orange;

    if (totalPaymentStr.contains('(')) {
      final parts = totalPaymentStr.split('(');
      amountStr = parts[0].trim();
      if (parts.length > 1) {
        method = parts[1].replaceAll(')', '').trim();
      }
      if (totalPaymentStr.contains('(Paid)')) {
        statusLabel = "Paid / Settled";
        statusColor = Colors.green;
      } else if (totalPaymentStr.contains('(Refunded)')) {
        statusLabel = "Refunded";
        statusColor = Colors.blue;
      }
    } else {
      amountStr = totalPaymentStr;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.beige,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.primaryColor, width: 2),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      Icon(Icons.receipt_long_rounded, color: AppColors.primaryColor, size: 40),
                      const SizedBox(height: 10),
                      CustomText(
                        "Payment Invoice",
                        color: AppColors.primaryColor,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Divider(color: AppColors.primaryColor, thickness: 1),
                const SizedBox(height: 10),
                _invoiceRow("Service:", serviceName),
                const SizedBox(height: 8),
                _invoiceRow("Schedule:", dateTimeStr),
                const SizedBox(height: 8),
                _invoiceRow("Payment Method:", method),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText("Payment Status:", color: AppColors.primaryColor, fontWeight: FontWeight.w600, fontSize: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: statusColor),
                      ),
                      child: CustomText(
                        statusLabel,
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                const Divider(color: AppColors.primaryColor, thickness: 1),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                      statusLabel.contains("Paid") ? "Amount Paid:" : "Amount Due:",
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    CustomText(
                      amountStr,
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                Center(
                  child: InkWell(
                    onTap: () => Navigator.pop(dialogContext),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: CustomText(
                        "Close",
                        color: AppColors.beige,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _invoiceRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(label, color: AppColors.primaryColor, fontWeight: FontWeight.w600, fontSize: 14),
        const SizedBox(width: 10),
        Expanded(
          child: CustomText(
            value,
            color: AppColors.primaryColor.withOpacity(0.8),
            fontSize: 14,
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final workerName = widget.booking['worker_name'] ?? 'John Silva';
    final rating = widget.booking['worker_rating'] ?? 0.0;
    final service = widget.booking['service_name'] ?? 'Gardener';
    final location = widget.booking['worker_location'] ?? 'Colombo';
    final date = widget.booking['booking_date'] ?? '';
    final time = widget.booking['booking_time'] ?? '';
    final price = widget.booking['total_payment'] ?? 'Rs. 1000.00';
    final status = widget.booking['status'] ?? 'PENDING';
    final workerId = widget.booking['worker_id'] ?? 2;
    final serviceAddress = widget.booking['address'] ?? '';

    Color statusColor;
    if (status == 'PENDING') {
      statusColor = Colors.orange;
    } else if (status == 'ONGOING' || status == 'STARTED' || status == 'UNPAID') {
      statusColor = Colors.blue;
    } else if (status == 'COMPLETED') {
      statusColor = Colors.green;
    } else {
      statusColor = Colors.red;
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.beige,
        border: Border.all(color: AppColors.darkBrown),
        borderRadius: BorderRadius.circular(12)
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              (() {
                final path = widget.booking['worker_profile_picture'];
                if (path != null && path != 'default' && path.toString().isNotEmpty) {
                  final file = File(path.toString());
                  if (file.existsSync()) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.file(
                        file,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    );
                  }
                }
                return Image.asset(
                  "assets/icons/profile.png",
                  height: 80,
                  width: 80,
                  fit: BoxFit.cover,
                );
              })(),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: CustomText(
                            workerName,
                            fontSize: 18,
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.bold,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              color: Colors.yellow,
                              size: 20,
                            ),
                            CustomText(
                              rating.toString(),
                              fontSize: 16,
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.bold,
                            ),                            
                          ],
                        )
                      ],
                    ),
                    CustomText(
                      "$service Specialist",
                      fontSize: 14,
                      color: AppColors.ash,
                      fontWeight: FontWeight.bold,
                    ),
                    const Divider(color: AppColors.primaryColor, thickness: 1),
                    BookingInfoRow(icon: Icons.location_on_outlined, text: location),
                    const SizedBox(height: 2),
                    BookingInfoRow(icon: Icons.calendar_today_outlined, text: "$date, $time"),
                    const SizedBox(height: 2),
                    BookingInfoRow(icon: Icons.payments_outlined, text: price),
                    Builder(builder: (_) {
                      final extraHrs = (widget.booking['extra_hours'] as num?)?.toDouble() ?? 0.0;
                      if (extraHrs <= 0) return const SizedBox.shrink();
                      return Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.orange.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.orange.withOpacity(0.5)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.more_time_rounded, size: 14, color: Colors.orange),
                              const SizedBox(width: 5),
                              CustomText(
                                "+${extraHrs.toStringAsFixed(1)} hr(s) extra time added",
                                color: Colors.orange.shade800,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    if (serviceAddress.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      BookingInfoRow(icon: Icons.home_work_outlined, text: "Service at: $serviceAddress"),
                    ],
                    if (status == 'UNPAID' && price.toString().contains('Cash')) ...[
                      const SizedBox(height: 5),
                      Row(
                        children: const [
                          Icon(Icons.warning_amber_rounded, color: Colors.red, size: 16),
                          SizedBox(width: 5),
                          Expanded(
                            child: CustomText(
                              "Please pay the service provider",
                              color: Colors.red,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const Divider(
            color: AppColors.primaryColor,
            thickness: 1,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              StatusCard(
                borderColor: statusColor,
                textColor: statusColor,
                status: status == 'PENDING' ? 'PENDING' : ((status == 'STARTED' || status == 'UNPAID') ? 'ONGOING' : status),
              ),
              // Text Worker Chat Link
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => UserChat(
                        contactId: workerId,
                        contactName: workerName,
                      ),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: CustomText(
                    "Text Worker",
                    color: AppColors.beige,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Payment Info Button
              InkWell(
                onTap: () => _showPaymentInvoiceDialog(context, service, "$date, $time", price),
                child: Container(
                  margin: const EdgeInsets.only(right: 6),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.darkBrown.withOpacity(0.15),
                    border: Border.all(color: AppColors.darkBrown),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.receipt_long_rounded, color: AppColors.darkBrown, size: 14),
                      const SizedBox(width: 4),
                      const CustomText(
                        "Payment Info",
                        color: AppColors.darkBrown,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                ),
              ),
              // Rating Trigger Button
              if (status == 'COMPLETED' && !_loadingReviewStatus && !_hasReviewed) ...[
                InkWell(
                  onTap: () => _showReviewDialog(context),
                  child: Container(
                    margin: const EdgeInsets.only(right: 6),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const CustomText(
                      "Rate & Review",
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
              // Payment Trigger Button when UNPAID
              if (status == 'UNPAID') ...[
                if (price.toString().contains('Card') && !price.toString().contains('(Paid)')) ...[
                  InkWell(
                    onTap: () => _showPaymentDialog(context),
                    child: Container(
                      margin: const EdgeInsets.only(right: 6),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.payment_rounded, color: Colors.white, size: 14),
                          SizedBox(width: 4),
                          CustomText(
                            "Pay Now",
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ],
                      ),
                    ),
                  ),
                ] else if (price.toString().contains('Cash')) ...[
                  InkWell(
                    onTap: () async {
                      final cleanPrice = price.split('(')[0].trim();
                      final payingPayment = "$cleanPrice (Cash) (Paying)";
                      await DatabaseHelper.instance.requestCashPayment(widget.booking['id'], payingPayment);
                      widget.onReviewSubmitted();

                      if (!context.mounted) return;
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            backgroundColor: AppColors.beige,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: BorderSide(color: AppColors.primaryColor, width: 2),
                            ),
                            title: Row(
                              children: [
                                Icon(Icons.payments_rounded, color: AppColors.primaryColor),
                                const SizedBox(width: 8),
                                const CustomText("Pay Service Provider", fontWeight: FontWeight.bold, fontSize: 18),
                              ],
                            ),
                            content: CustomText(
                              "Please physically pay $cleanPrice to the service provider in cash.",
                              color: AppColors.primaryColor,
                              fontSize: 14,
                            ),
                            actions: [
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryColor),
                                onPressed: () => Navigator.pop(context),
                                child: const CustomText("OK", color: AppColors.beige, fontWeight: FontWeight.bold),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 6),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.payment_rounded, color: Colors.white, size: 14),
                          SizedBox(width: 4),
                          CustomText(
                            "Pay Now",
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
              // Cancellation Trigger
              if (status == 'PENDING' || status == 'ACCEPTED') ...[
                CancelButton(
                  onTap: widget.onCancel,
                  isEnabled: _canCancelBooking(date, time),
                ),
              ],
            ],
          )
        ],
      ),
    );
  }
}

class CancelButton extends StatelessWidget {
  const CancelButton({
    required this.onTap,
    this.isEnabled = true,
    super.key,
  });

  final VoidCallback onTap;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isEnabled ? onTap : () {
        SnackBarr.showSnackBar(
          context,
          "Cancellations are locked within 24 hours of starting time.",
          type: AnimatedSnackBarType.warning
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isEnabled ? Colors.red : Colors.grey.shade400,
          border: Border.all(color: isEnabled ? Colors.red : Colors.grey.shade400),
          borderRadius: BorderRadius.circular(8)
        ),
        child: const CustomText(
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
        const SizedBox(width: 8),
        Expanded(
          child: CustomText(
            text,
            fontSize: 13,
            color: AppColors.primaryColor,
            fontWeight: FontWeight.w600,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class PaymentMethodsTile extends StatelessWidget {
  const PaymentMethodsTile({
    required this.cardType,
    required this.cardNumber,
    required this.cardHolder, // New field added
    required this.expiryDate, // New field added
    required this.isSelected,
    required this.onTap,
    this.onDelete,
    this.onEdit,
    super.key,
  });

  final String cardType;
  final String cardNumber;
  final String cardHolder; // New field added
  final String expiryDate; // New field added
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback? onDelete;
  final VoidCallback? onEdit;

  String formatMaskedCardNumber(String number) {
    String cleanNumber = number.replaceAll(' ', '');
    if (cleanNumber.length < 4) return cleanNumber;
    String lastFour = cleanNumber.substring(cleanNumber.length - 4);
    return "**** **** **** $lastFour";
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: AppColors.beige,
          border: isSelected
              ? Border.all(color: AppColors.primaryColor, width: 2)
              : Border.all(color: Colors.transparent, width: 2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      // ignore: deprecated_member_use
                      color: AppColors.ash.withOpacity(.2),
                    ),
                    child: Icon(
                      Icons.credit_card_rounded,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          cardType,
                          color: AppColors.primaryColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        const SizedBox(height: 2),
                        CustomText(
                          formatMaskedCardNumber(cardNumber),
                          color: AppColors.primaryColor,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            CustomText(
                              cardHolder.toUpperCase(),
                              // ignore: deprecated_member_use
                              color: AppColors.primaryColor.withOpacity(0.6),
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                            const SizedBox(width: 10),
                            CustomText(
                              expiryDate,
                              // ignore: deprecated_member_use
                              color: AppColors.primaryColor.withOpacity(0.6),
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle_rounded, color: Colors.green, size: 20),
            PopupMenuButton(
              color: AppColors.beige,
              iconColor: AppColors.primaryColor,
              onSelected: (value) {
                if (value == "delete") onDelete?.call();
                if (value == "edit") onEdit?.call();
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'edit',
                  child: CustomText("Edit",
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 13),
                ),
                const PopupMenuItem(
                  value: 'delete',
                  child: CustomText("Delete", color: Colors.red),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
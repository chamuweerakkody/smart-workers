
import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class SavedAddressesTile extends StatelessWidget {
  const SavedAddressesTile({
    required this.title,
    required this.address,
    this.onDelete,
    this.onEdit,
    super.key,
  });

  final String title;
  final String address;

  final VoidCallback? onDelete;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),

      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),

        color: AppColors.beige,
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(5),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),

                    // ignore: deprecated_member_use
                    color: AppColors.ash.withOpacity(.2),
                  ),

                  child: Icon(
                    Icons.location_on_outlined,

                    color: AppColors.primaryColor,
                  ),
                ),

                SizedBox(width: 15),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      CustomText(
                        title,

                        color: AppColors.primaryColor,

                        fontSize: 16,

                        fontWeight: FontWeight.bold,
                      ),

                      SizedBox(height: 2),

                      CustomText(
                        address,

                        color: AppColors.primaryColor,

                        fontSize: 13,

                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          PopupMenuButton(
            color: AppColors.beige,

            iconColor: AppColors.primaryColor,

            onSelected: (value) {
              if (value == "delete") {
                onDelete?.call();
              }

              if (value == "edit") {
                onEdit?.call();
              }
            },

            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'edit',

                child: CustomText(
                  "Edit",

                  color: Colors.black,

                  fontWeight: FontWeight.bold,

                  fontSize: 13,
                ),
              ),

              const PopupMenuItem(
                value: 'delete',

                child: CustomText("Delete", color: Colors.red),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

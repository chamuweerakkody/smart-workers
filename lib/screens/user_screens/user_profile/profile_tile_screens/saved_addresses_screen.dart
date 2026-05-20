import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/custom_textfield.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/widgets/profile_tile_screen_header.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/widgets/saved_addresses_tile.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class SavedAddressesScreen extends StatefulWidget {
  const SavedAddressesScreen({super.key});

  @override
  State<SavedAddressesScreen> createState() => _SavedAddressesScreenState();
}

class _SavedAddressesScreenState extends State<SavedAddressesScreen> {
  final TextEditingController _titleController = TextEditingController();

  final TextEditingController _addressController = TextEditingController();

  List<Map<String, String>> savedAddresses = [];

  void showAddressBottomSheet({int? index}) {
    bool isEdit = index != null;

    if (isEdit) {
      _titleController.text = savedAddresses[index]["title"]!;

      _addressController.text = savedAddresses[index]["address"]!;
    } else {
      _titleController.clear();
      _addressController.clear();
    }

    showModalBottomSheet(
      isScrollControlled: true,
      context: context,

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

            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              CustomTextField(
                controller: _titleController,

                hintText: "Title",

                labelText: "Title (e.g. Home, Gym)",

                containerColor: AppColors.beige,

                color: AppColors.primaryColor,
              ),

              SizedBox(height: 10),

              CustomTextField(
                controller: _addressController,

                hintText: "Full Address",

                labelText: "Full Address",

                containerColor: AppColors.beige,

                color: AppColors.primaryColor,
              ),

              SizedBox(height: 20),

              Center(
                child: CustomButton(
                  text: isEdit ? "Save Changes" : "Save Address",

                  onTap: () {
                    if (_titleController.text.trim().isEmpty ||
                        _addressController.text.trim().isEmpty) {
                      return;
                    }

                    setState(() {
                      if (isEdit) {
                        savedAddresses[index] = {
                          "title": _titleController.text,

                          "address": _addressController.text,
                        };
                      } else {
                        savedAddresses.add({
                          "title": _titleController.text,

                          "address": _addressController.text,
                        });
                      }
                    });

                    _titleController.clear();
                    _addressController.clear();

                    Navigator.pop(context);
                  },

                  color: AppColors.beige,

                  containerColor: AppColors.primaryColor,
                ),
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
            ProfileTileScreenHeader(text: "Saved Addresses"),

            Expanded(
              child: savedAddresses.isEmpty
                  ? Center(
                      child: CustomText(
                        "No Saved Addresses",

                        color: AppColors.beige,

                        fontSize: 18,

                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : ListView.separated(
                      itemCount: savedAddresses.length,

                      separatorBuilder: (context, index) {
                        return SizedBox(height: 10);
                      },

                      itemBuilder: (context, index) {
                        return SavedAddressesTile(
                          title: savedAddresses[index]["title"]!,

                          address: savedAddresses[index]["address"]!,

                          onDelete: () {
                            setState(() {
                              savedAddresses.removeAt(index);
                            });
                          },

                          onEdit: () {
                            showAddressBottomSheet(index: index);
                          },
                        );
                      },
                    ),
            ),

            Align(
              alignment: Alignment.bottomRight,

              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 15, vertical: 20),

                child: FloatingActionButton.extended(
                  backgroundColor: AppColors.beige,

                  icon: Icon(
                    Icons.add_rounded,

                    color: AppColors.primaryColor,

                    size: 22,
                  ),

                  label: CustomText(
                    "Add New Address",

                    color: AppColors.primaryColor,

                    fontSize: 15,

                    fontWeight: FontWeight.bold,
                  ),

                  onPressed: () {
                    showAddressBottomSheet();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


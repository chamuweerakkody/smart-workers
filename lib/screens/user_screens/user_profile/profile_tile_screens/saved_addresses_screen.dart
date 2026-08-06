import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/custom_textfield.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/helpers/snack_bar.dart';
import 'package:smart_workers/database/database_helper.dart';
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

  List<Map<String, dynamic>> savedAddresses = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAddresses();
  }

  void _loadAddresses() async {
    final list = await DatabaseHelper.instance.getAddressesForUser(SessionManager.userId);
    if (!mounted) return;
    setState(() {
      savedAddresses = list;
      isLoading = false;
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void showAddressBottomSheet({int? index}) {
    bool isEdit = index != null;

    if (isEdit) {
      _titleController.text = savedAddresses[index]["title"] ?? '';
      _addressController.text = savedAddresses[index]["address"] ?? '';
    } else {
      _titleController.clear();
      _addressController.clear();
    }

    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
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
                  isEdit ? "Edit Address" : "Add New Address",
                  color: AppColors.primaryColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 15),
                CustomTextField(
                  controller: _titleController,
                  hintText: "Title",
                  labelText: "Title (e.g. Home, Office)",
                  containerColor: AppColors.beige,
                  color: AppColors.primaryColor,
                ),
                const SizedBox(height: 10),
                CustomTextField(
                  controller: _addressController,
                  hintText: "Full Address",
                  labelText: "Full Address",
                  containerColor: AppColors.beige,
                  color: AppColors.primaryColor,
                ),
                const SizedBox(height: 20),
                Center(
                  child: CustomButton(
                    text: isEdit ? "Save Changes" : "Save Address",
                    onTap: () async {
                      final title = _titleController.text.trim();
                      final addr = _addressController.text.trim();

                      if (title.isEmpty || addr.isEmpty) {
                        SnackBarr.showSnackBar(context, "Please fill in all address details.", type: AnimatedSnackBarType.warning);
                        return;
                      }

                      if (isEdit) {
                        final addressId = savedAddresses[index]['id'];
                        if (addressId != null) {
                          await DatabaseHelper.instance.updateAddress(addressId, {
                            'title': title,
                            'address': addr,
                          });
                        }
                      } else {
                        await DatabaseHelper.instance.addAddress({
                          'user_id': SessionManager.userId,
                          'title': title,
                          'address': addr,
                        });
                      }

                      _titleController.clear();
                      _addressController.clear();

                      if (!mounted) return;
                      Navigator.pop(context);
                      SnackBarr.showSnackBar(context, "Address saved successfully!", type: AnimatedSnackBarType.success);
                      _loadAddresses();
                    },
                    color: AppColors.beige,
                    containerColor: AppColors.primaryColor,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _deleteAddress(int addressId) async {
    await DatabaseHelper.instance.deleteAddress(addressId);
    SnackBarr.showSnackBar(context, "Address deleted successfully.", type: AnimatedSnackBarType.info);
    _loadAddresses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            const ProfileTileScreenHeader(text: "Saved Addresses"),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : savedAddresses.isEmpty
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
                            return const SizedBox(height: 10);
                          },
                          itemBuilder: (context, index) {
                            final item = savedAddresses[index];
                            final addressId = item['id'];

                            return SavedAddressesTile(
                              title: item["title"] ?? '',
                              address: item["address"] ?? '',
                              onDelete: () {
                                if (addressId != null) {
                                  _deleteAddress(addressId);
                                }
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
                margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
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

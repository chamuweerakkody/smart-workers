import 'package:flutter/material.dart';

class Colors {
  static const Color primaryColor = Color(0xFF6B4F3A);
  static const Color darkBrown = Color(0xFF3E2C23);
  static const Color lightBrown = Color(0xFF8D6E63);
  static const Color yellow = Color(0xFFF4B400);
  static const Color beige = Color(0xFFF5F5DC);

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
 // static const Color transparent = Colors.transparent;

  static const Color ash = Color(0xFF9B9B9B);
  static const Color lightGrey = Color(0xFFE0E0E0);
  static const Color grey = Color(0xFF757575);
  static const Color darkGrey = Color(0xFF424242);

  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);

  static const Color pending = Color(0xFFFFC107);
  static const Color accepted = Color(0xFF42A5F5);
  static const Color ongoing = Color(0xFF7E57C2);
  static const Color completed = Color(0xFF4CAF50);
  static const Color cancelled = Color(0xFFE53935);

  static const Color background = Color(0xFFF8F8F8);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color scaffoldBackground = Color(0xFFF5F5DC);

  static const Color primaryText = Color(0xFF3E2C23);
  static const Color secondaryText = Color(0xFF757575);
  static const Color hintText = Color(0xFFBDBDBD);

  static const Color border = Color(0xFFD6D6D6);
  static const Color divider = Color(0xFFEAEAEA);

  static const Color onlinePayment = Color(0xFF1976D2);
  static const Color cashPayment = Color(0xFF43A047);

  static const Color star = Color(0xFFFFC107);

  static const Color shadow = Color(0x33000000);
}










//disc
 //db
 //usetb
 //session mn static double get userDiscount => (currentUser?['discount_percentage'] as num?)?.toDouble() ?? 0.0;
 //_calculateHoursAndPayment 
  // Calculate raw base payment
    //  final rawBasePay = hours * rate;

    //  // Fetch user discount rate from the session
    //  final userDiscountPercent = SessionManager.userDiscount; // e.g. 5.0
    //  final discountAmount = rawBasePay * (userDiscountPercent / 100.0);
     
    //  // Base payment after applying discount
    //  final basePay = rawBasePay - discountAmount; 
    //  double fee = 0.0;
    //  if (paymentMethod == 'Card') {
    //    fee = (basePay * 0.05) + clientDeferredFee;
    //  }
    //  setModalState(() {
    //    workingHours = hours;
    //    totalPaymentAmount = basePay + fee;
    //  });


    // Display the discount line if user has one
//  if (SessionManager.userDiscount > 0)
//         Row(
//      mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         CustomText(
//            "Discount (${SessionManager.userDiscount.toStringAsFixed(0)}%)",
//      color: Colors.green,
//  fontSize: 15,
//         fontWeight: FontWeight.bold,
//        ),
//             CustomText(
//      "- Rs. ${(workingHours * parseHourlyRate(widget.provider['hourly_rate'] ?? '1000') * (SessionManager.userDiscount / 100.0)).toStringAsFixed(2)}",
//                  color: Colors.green,
//              fontSize: 15,
//            fontWeight: FontWeight.bold,
//             ),
//        ],
//      ),

//_confirmBooking
//   final rate = parseHourlyRate(widget.provider['hourly_rate'] ?? '1000');
//  final rawBasePayment = workingHours * rate;
//  // Fetch discount details
//       final userDiscountPercent = SessionManager.userDiscount;
//       final discountAmount = rawBasePayment * (userDiscountPercent / 100.0);
                                            
//    // Base payment stored will be the discounted one
// final basePayment = rawBasePayment - discountAmount;
                                            
//    double clientFee = 0.0;
//  double providerFee = 0.0;
// if (selectedPaymentMethod == 'Card') {
//    clientFee = (basePayment * 0.05) + clientDeferredFee;
//      providerFee = (basePayment * 0.05) + providerDeferredFee;
//     }



    //RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&^#()_+=-])[A-Za-z\d@$!%*?&^#()_+=-]{8,}$'






    //v
    //db
    //calculatehourpay
    //   final basePay = hours * rate; // E.g. Rs. 3000
     
    //  // 1. Calculate 15% VAT on the base payment
    //  final vatRate = 15.0; // 15% VAT
    //  final vatAmount = basePay * (vatRate / 100.0); // E.g. Rs. 450

    //  double fee = 0.0;
    //  if (paymentMethod == 'Card') {
    //    fee = (basePay * 0.05) + clientDeferredFee;
    //  }

    //  setModalState(() {
    //    workingHours = hours;
    //    // 2. Add the VAT amount to the final total
    //    totalPaymentAmount = basePay + fee + vatAmount; 
    //  });


//     Row(
//          mainAxisAlignment: MainAxisAlignment.spaceBetween,
//        children: [
//       const CustomText(
//        "VAT (15%)",
//    color: AppColors.primaryColor,
//    fontSize: 15,
//        fontWeight: FontWeight.bold,
//                                            ),
//        CustomText(
// "Rs. ${(workingHours * parseHourlyRate(widget.provider['hourly_rate'] ?? '1000') * 0.15).toStringAsFixed(2)}",
//        color: AppColors.primaryColor,
//            fontSize: 15,
//      fontWeight: FontWeight.bold,
//     ),
//     ],
//     ),


  //   final rate = parseHourlyRate(widget.provider['hourly_rate'] ?? '1000');
  //  final basePayment = workingHours * rate;
  //      // 1. Calculate VAT amount
  //    final vatAmount = basePayment * 0.15;
                                            
  //      double clientFee = 0.0;
  //     double providerFee = 0.0;
  //   if (selectedPaymentMethod == 'Card') {
  //      clientFee = (basePayment * 0.05) + clientDeferredFee;
  //  providerFee = (basePayment * 0.05) + providerDeferredFee;
  //       }
          
          //invoice DIalog
              // Retrieve vat_amount from the booking map
    // final vatAmount = (widget.booking['vat_amount'] as num?)?.toDouble() ?? 0.0;

    // // Render in list of rows:
    // Row(
    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //   children: [
    //     const CustomText("VAT (15%)"),
    //     CustomText("Rs. ${vatAmount.toStringAsFixed(2)}"),
    //   ],
    // )





  //addr
  //
  //dghel
  //Future<int> addAddress(Map<String, dynamic> address) async {
//   final db = await instance.database;
//   final userId = address['user_id'];
  
//   // 1. Query the current count of saved addresses for the user
//   final countResult = Sqflite.firstIntValue(await db.rawQuery(
//     'SELECT COUNT(*) FROM user_addresses WHERE user_id = ?', [userId]
//   )) ?? 0;

//   // 2. If already at 3, reject the insertion by returning -1
//   if (countResult >= 3) {
//     return -1;
//   }

//   return await db.insert('user_addresses', address);
// }  

//saveadsc
//// Inside saved_addresses_screen.dart where the "Save" button is pressed:
// if (!isEdit && savedAddresses.length >= 3) {
//   SnackBarr.showSnackBar(
//     context, 
//     "Address limit reached! You can only save up to 3 addresses.", 
//     type: AnimatedSnackBarType.warning
//   );
//   return;
// }

//prvdet
// Inside provider_details.dart under the "+ Add Different Address" InkWell tap:
// onTap: () async {
//   // Fetch the latest list of addresses to check current count
//   final currentAddresses = await DatabaseHelper.instance.getAddressesForUser(SessionManager.userId);
  
//   if (currentAddresses.length >= 3) {
//     SnackBarr.showSnackBar(
//       context, 
//       "You can only save up to 3 addresses. Please delete an address first.", 
//       type: AnimatedSnackBarType.warning
//     );
//     return; // Block opening the "Add Address" dialog
//   }
  
//   // Otherwise, proceed to show the add address dialog...
//   _showAddAddressDialog(context, ...);
// }






//adduserprofile
//db ver
//usertb age
//Future<int> updateUserPersonalInfo({
//   required int userId,
//   required String name,
//   required String email,
//   required String phone,
//   required String idNumber,
//   required String age, // 1. Add age parameter
// }) async {
//   final db = await instance.database;
//   final ageInt = int.tryParse(age) ?? 0; // 2. Convert to integer safely
  
//   return await db.update(
//     'users',
//     {
//       'name': name,
//       'email': email,
//       'phone': phone,
//       'id_number': idNumber,
//       'age': ageInt, // 3. Update SQLite record
//     },
//     where: 'id = ?',
//     whereArgs: [userId],
//   );
// }

//sessinm
//// Converts the database int to string safely to prevent type casting crashes
//static String get userAge => _currentUser?['age']?.toString() ?? '';
// static void updatePersonalInfo({
//   required String name,
//   required String email,
//   required String phone,
//   required String idNumber,
//   required String age, // 1. Add parameter
// }) {
//   if (_currentUser != null) {
//     _currentUser = Map<String, dynamic>.from(_currentUser!)
//       ..['name'] = name
//       ..['email'] = email
//       ..['phone'] = phone
//       ..['id_number'] = idNumber
//       ..['age'] = age; // 2. Write to session map
//   }
// }

//ui
//final TextEditingController _ageController = TextEditingController();
// initState(): _ageController.text = SessionManager.userAge;
//In dispose()
//infoTile(Icons.calendar_month_rounded, "Age", _ageController.text),
// CustomTextField(
//   controller: _ageController,
//   hintText: "Age",
//   labelText: "Age",
//   color: AppColors.primaryColor,
//   containerColor: AppColors.beige,
//   icon: Icons.calendar_month_outlined,
//   keyboardType: TextInputType.number, // Set keyboard to numeric
// ),

//final age = _ageController.text.trim();

// Save to SQLite
// await DatabaseHelper.instance.updateUserPersonalInfo(
//   userId: SessionManager.userId,
//   name: name,
//   email: email,
//   phone: phone,
//   idNumber: idNumber,
//   age: age,
// );

// // Update Session Manager
// SessionManager.updatePersonalInfo(
//   name: name,
//   email: email,
//   phone: phone,
//   idNumber: idNumber,
//   age: age,
// );



//worker
//static const _databaseVersion = 17; // Increment from 16 to 17
// CREATE TABLE worker_details (
//   id $idType,
//   user_id $integerType,
//   id_number $textNullableType,
//   location $textNullableType,
//   travel_radius $textNullableType,
//   bio $textNullableType,
//   rating $realDefaultZero,
//   reviews_count $integerDefaultZero,
//   is_verified INTEGER DEFAULT 0,
//   bank_name $textNullableType,
//   card_holder $textNullableType,
//   card_type $textNullableType,
//   card_number $textNullableType,
//   expiry_date $textNullableType,
//   cvv $textNullableType,
//   gender $textNullableType, -- Add this column here
//   FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
//)

// Future<void> updateWorkerDetails({
//   required int userId,
//   required String name,
//   required String idNumber,
//   required String location,
//   required String travelRadius,
//   required String bio,
//   required String gender, // 1. Add this parameter
//   required Map<String, Map<String, String>> services,
// }) async {
//   final db = await instance.database;
  
//   // Update u.name in users table
//   await db.update('users', {'name': name}, where: 'id = ?', whereArgs: [userId]);

//   // Update worker_details in database
//   await db.update('worker_details', {
//     'id_number': idNumber,
//     'location': location,
//     'travel_radius': travelRadius,
//     'bio': bio,
//     'gender': gender // 2. Add this map key/value
//   }, where: 'user_id = ?', whereArgs: [userId]);
  
//   // ... rest of method
// }

// SELECT u.name, u.phone, u.profile_picture, u.email,
//        wd.id_number, wd.location, wd.travel_radius, wd.bio, wd.rating, wd.reviews_count, wd.is_verified,
//        wd.bank_name, wd.card_holder, wd.card_type, wd.card_number, wd.expiry_date, wd.cvv, 
//        wd.gender -- Add this field to the select query
// FROM users u
// JOIN worker_details wd ON u.id = wd.user_id
// WHERE u.id = ?

//busidet
//final TextEditingController _genderController = TextEditingController();
// loadbusinprofi  _genderController.text = profile['gender'] ?? '';
////_genderController.dispose();

// CustomText(
//   "Gender: ${_genderController.text}",
//   fontSize: 13,
//   color: AppColors.ash,
// ),   
//
//CustomTextField(
//   controller: _genderController,
//   hintText: "Enter Gender",
//   labelText: "Gender",
//   color: AppColors.primaryColor,
//   containerColor: AppColors.beige,
//   icon: Icons.person_outline_rounded,
// ), 
//
//await DatabaseHelper.instance.updateWorkerDetails(
//   userId: SessionManager.userId,
//   name: _nameController.text.trim(),
//   idNumber: _idController.text.trim(),
//   gender: _genderController.text.trim(), // Pass gender here
//   location: updatedDetails.values.isNotEmpty ? updatedDetails.values.first['location']! : 'Not Provided',
//   travelRadius: updatedDetails.values.isNotEmpty ? updatedDetails.values.first['travel_radius']! : '0 km',
//   bio: updatedDetails.values.isNotEmpty ? updatedDetails.values.first['description']! : 'No bio',
//   services: updatedDetails,
// );  

//showin customer
//dbhelp
// Future<List<Map<String, dynamic>>> getProvidersByService(String serviceName) async {
//final db = await instance.database;
// return await db.rawQuery('''
//  SELECT u.id, u.name, u.phone, u.profile_picture, 
//            wd.id_number, wd.rating, wd.reviews_count, wd.is_verified, 
//            wd.gender, -- Add this new column here
//            ws.service_name, ws.experience, ws.hourly_rate,
//            ws.location, ws.travel_radius, ws.description AS bio
//     FROM users u
//     JOIN worker_details wd ON u.id = wd.user_id
//     JOIN worker_services ws ON u.id = ws.worker_id
//     WHERE ws.service_name = ?
//   ''', [serviceName]);
// }

//provider details
                                  // CustomText(
                                  //   "$serviceName Specialist",
                                  //   color: AppColors.ash,
                                  //   fontSize: 15,
                                  //   fontWeight: FontWeight.bold,
                                  // ),

                                  // // Add this gender block here:
                                  // (() {
                                  //   final gender = widget.provider['gender'] ?? '';
                                  //   if (gender.toString().isEmpty) {
                                  //     return const SizedBox.shrink();
                                  //   }
                                  //   return Padding(
                                  //     padding: const EdgeInsets.only(top: 4),
                                  //     child: CustomText(
                                  //       "Gender: $gender",
                                  //       color: AppColors.ash,
                                  //       fontSize: 13,
                                  //       fontWeight: FontWeight.w600,
                                  //     ),
                                  //   );
                                  // })(),





//disc by paymeth

        //  final rawBasePay = hours * rate;

        // // 1. Determine discount percentage based on the selected payment method
        // double discountPercent = 0.0;
        // if (paymentMethod == 'Card') {
        //   discountPercent = 2.0; // 2% for Card
        // } else if (paymentMethod == 'Cash') {
        //   discountPercent = 5.0; // 5% for Cash
        // }

        // // 2. Calculate and deduct the discount
        // final discountAmount = rawBasePay * (discountPercent / 100.0);
        // final basePay = rawBasePay - discountAmount; 

        // double fee = 0.0;
        // if (paymentMethod == 'Card') {
        //   fee = (basePay * 0.05) + clientDeferredFee;
        // }

        // setModalState(() {
        //   workingHours = hours;
        //   totalPaymentAmount = basePay + fee;
        // });  
        //
        //                                          // Dynamically show 2% or 5% discount line
                                          // Builder(builder: (context) {
                                          //   double discountPercent = selectedPaymentMethod == 'Card' ? 2.0 : 5.0;
                                          //   double rawPrice = workingHours * parseHourlyRate(widget.provider['hourly_rate'] ?? '1000');
                                          //   double discountAmount = rawPrice * (discountPercent / 100.0);
                                            
                                          //   return Row(
                                          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          //     children: [
                                          //       CustomText(
                                          //         "Discount (${discountPercent.toStringAsFixed(0)}%)",
                                          //         color: Colors.green,
                                          //         fontSize: 15,
                                          //         fontWeight: FontWeight.bold,
                                          //       ),
                                          //       CustomText(
                                          //         "- Rs. ${discountAmount.toStringAsFixed(2)}",
                                          //         color: Colors.green,
                                          //         fontSize: 15,
                                          //         fontWeight: FontWeight.bold,
                                          //       ),
                                          //     ],
                                          //   );
                                          // }),  
                                          //
                                              //  final rate = parseHourlyRate(widget.provider['hourly_rate'] ?? '1000');
                                              //  final rawBasePayment = workingHours * rate;
                                               
                                              //  // 1. Determine discount based on finalized payment method
                                              //  double discountPercent = selectedPaymentMethod == 'Card' ? 2.0 : 5.0;
                                              //  double discountAmount = rawBasePayment * (discountPercent / 100.0);
                                               
                                              //  // 2. Apply discount
                                              //  final basePayment = rawBasePayment - discountAmount;
                                               
                                              //  double clientFee = 0.0;
                                              //  double providerFee = 0.0;
                                              //  if (selectedPaymentMethod == 'Card') {
                                              //    clientFee = (basePayment * 0.05) + clientDeferredFee;
                                              //    providerFee = (basePayment * 0.05) + providerDeferredFee;
                                              //  }   
                                              //


//get one us report in adm pan
// //                      return Card(
//                         color: AppColors.beige,
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                         child: ListTile(
//                           onTap: () => _showSingleUserReport(context, u, 'Smart User'), // Add this tap event
//                           leading: AvatarWidget(avatarType: avatar, size: 40, iconSize: 22),
//                           title: CustomText(name, ...),  
//
//In the Worker List View (Around Line 2125)
//                      return Card(
                        // color: AppColors.beige,
                        // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                         // InkWell(
//                          onTap: () => _showSingleUserReport(context, u, 'Smart Worker'),
//                             child: ExpansionTile(
//                                 leading: AvatarWidget(...),
//                            title: CustomText(...),
//   ),
// )    

//268 line
  // void _showSingleUserReport(BuildContext context, Map<String, dynamic> user, String role) {
  //   final userId = user['id'];
  //   final name = user['name'] ?? 'No Name';
    
  //   // 1. Filter bookings relating only to this specific user/worker
  //   final userBookings = _bookings.where((b) {
  //     return role == 'Smart User' ? b['user_id'] == userId : b['worker_id'] == userId;
  //   }).toList();

  //   int totalJobs = userBookings.length;
  //   int completedJobs = 0;
  //   double moneyExchanged = 0.0;
  //   double platformEarnings = 0.0;

  //   // 2. Loop and sum the payments and fees
  //   for (var b in userBookings) {
  //     if (b['status'] == 'COMPLETED') {
  //       completedJobs++;
  //       final basePay = (b['base_payment'] as num?)?.toDouble() ?? 0.0;
  //       final clientFee = (b['client_fee'] as num?)?.toDouble() ?? 0.0;
  //       final providerFee = (b['provider_fee'] as num?)?.toDouble() ?? 0.0;

  //       if (role == 'Smart User') {
  //         moneyExchanged += basePay + clientFee; // Total spent by customer
  //         platformEarnings += clientFee; // App revenue from customer
  //       } else {
  //         moneyExchanged += basePay - providerFee; // Net earned by worker
  //         platformEarnings += providerFee; // App revenue from worker
  //       }
  //     }
  //   }

  //   // 3. Show stats inside a dialog pop-up
  //   showDialog(
  //     context: context,
  //     builder: (ctx) => AlertDialog(
  //       backgroundColor: AppColors.beige,
  //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
  //       title: Column(
  //         children: [
  //           AvatarWidget(avatarType: user['profile_picture'] ?? 'default', size: 60),
  //           const SizedBox(height: 10),
  //           CustomText(name, color: AppColors.primaryColor, fontWeight: FontWeight.bold, fontSize: 18),
  //           CustomText(role == 'Smart User' ? "Client Report Summary" : "Worker Report Summary", color: AppColors.ash, fontSize: 13),
  //         ],
  //       ),
  //       content: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           const Divider(color: AppColors.primaryColor),
  //           _buildReportRow("Total Registered Bookings", "$totalJobs"),
  //           _buildReportRow("Completed Jobs", "$completedJobs"),
  //           _buildReportRow(
  //             role == 'Smart User' ? "Total Amount Spent" : "Net Payout Earnings",
  //             "Rs. ${moneyExchanged.toStringAsFixed(2)}"
  //           ),
  //           _buildReportRow("Platform Revenue Earned", "Rs. ${platformEarnings.toStringAsFixed(2)}"),
  //           const SizedBox(height: 10),
  //           CustomText("Registered on: ${user['created_at'] ?? 'Unknown'}", color: AppColors.ash, fontSize: 12, fontWeight: FontWeight.bold),
  //         ],
  //       ),
  //       actions: [
  //         TextButton(
  //           onPressed: () => Navigator.pop(ctx),
  //           child: const CustomText("Close", color: AppColors.primaryColor, fontWeight: FontWeight.bold),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildReportRow(String label, String value) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(vertical: 6.0),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       children: [
  //         CustomText(label, color: AppColors.primaryColor, fontSize: 13),
  //         CustomText(value, color: AppColors.primaryColor, fontWeight: FontWeight.bold, fontSize: 14),
  //       ],
  //     ),
  //   );
  // }                                      
  //
  //





  //delte
  //user prof
  //                     // --- ADDED: Delete Account Tile ---
                    //  ProfileTile(
                    //    onTap: () {
                    //      showDialog(
                    //        context: context,
                    //        builder: (dialogCtx) => AlertDialog(
                    //          backgroundColor: AppColors.beige,
                    //          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    //          title: const CustomText("Delete Account", color: Colors.red, fontWeight: FontWeight.bold, fontSize: 18),
                    //          content: const CustomText(
                    //            "Are you sure you want to permanently delete your account? This action cannot be undone and will delete all your bookings, messages, and saved details.",
                    //            color: AppColors.primaryColor,
                    //            fontSize: 14,
                    //          ),
                    //          actions: [
                    //            TextButton(
                    //              onPressed: () => Navigator.pop(dialogCtx),
                    //              child: const CustomText("Cancel", color: AppColors.ash, fontWeight: FontWeight.bold),
                    //            ),
                    //            TextButton(
                    //              onPressed: () async {
                    //                Navigator.pop(dialogCtx); // Close warning dialog
                                   
                    //                // 1. Delete user from SQLite
                    //                await DatabaseHelper.instance.deleteUser(SessionManager.userId);
                                   
                    //                // 2. Clear Session and route back to landing screen
                    //                SessionManager.logout();
                    //                if (context.mounted) {
                    //                  Navigator.pushAndRemoveUntil(
                    //                    context,
                    //                    MaterialPageRoute(builder: (context) => const RoleSelect()),
                    //                    (route) => false,
                    //                  );
                    //                }
                    //              },
                    //              child: const CustomText("Delete", color: Colors.red, fontWeight: FontWeight.bold),
                    //            ),
                    //          ],
                    //        ),
                    //      );
                    //    },
                    //    leadingIcon: Icons.delete_forever_rounded,
                    //    iconColor: Colors.red,
                    //    tileText: "Delete Account",
                    //    tileTextColor: Colors.red,
                    //  ),
                    //  // ----------------------------------

                    //  ProfileTile(
                    //    onTap: () {
                    //      SessionManager.logout();
                    //      Navigator.pushAndRemoveUntil(
                    //        context,
                    //        MaterialPageRoute(builder: (context) => const RoleSelect()),
                    //        (route) => false,
                    //      );
                    //    },
                    //    leadingIcon: Icons.logout_rounded,
                    //    iconColor: Colors.red,
                    //    tileText: "Log out",
                    //    tileTextColor: Colors.red,
                    //  ),  
//workerpro
//                    // --- ADDED: Delete Account Tile ---
                    // ProviderProfileTile(
                    //    onTap: () {
                    //      showDialog(
                    //        context: context,
                    //        builder: (dialogCtx) => AlertDialog(
                    //          backgroundColor: AppColors.beige,
                    //          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    //          title: const CustomText("Delete Account", color: Colors.red, fontWeight: FontWeight.bold, fontSize: 18),
                    //          content: const CustomText(
                    //            "Are you sure you want to permanently delete your professional account? All your service settings, description, and history will be cleared.",
                    //            color: AppColors.primaryColor,
                    //            fontSize: 14,
                    //          ),
                    //          actions: [
                    //            TextButton(
                    //              onPressed: () => Navigator.pop(dialogCtx),
                    //              child: const CustomText("Cancel", color: AppColors.ash, fontWeight: FontWeight.bold),
                    //            ),
                    //            TextButton(
                    //              onPressed: () async {
                    //                Navigator.pop(dialogCtx); // Close dialog
                                   
                    //                // 1. Delete worker details from SQLite
                    //                await DatabaseHelper.instance.deleteUser(SessionManager.userId);
                                   
                    //                // 2. Clear Session and route back to landing screen
                    //                SessionManager.logout();
                    //                if (context.mounted) {
                    //                  Navigator.pushAndRemoveUntil(
                    //                    context,
                    //                    MaterialPageRoute(builder: (context) => const RoleSelect()),
                    //                    (route) => false,
                    //                  );
                    //                }
                    //              },
                    //              child: const CustomText("Delete", color: Colors.red, fontWeight: FontWeight.bold),
                    //            ),
                    //          ],
                    //        ),
                    //      );
                    //    },
                    //    leadingIcon: Icons.delete_forever_rounded,
                    //    iconColor: Colors.red,
                    //    tileText: "Delete Account",
                    //    tileTextColor: Colors.red,
                    //  ),
                    // // ----------------------------------

                    // ProviderProfileTile(
                    //   onTap: _handleLogout,
                    //   leadingIcon: Icons.logout_rounded,
                    //   iconColor: Colors.red,
                    //   tileText: "Log out",
                    //   tileTextColor: Colors.red,
                    // ),


//db
//static const _databaseVersion = 17; // Increment from current version
//CREATE TABLE users (
//   id $idType,
//   name $textType,
//   phone $textType UNIQUE,
//   password $textType,
//   role $textType,
//   profile_picture TEXT DEFAULT 'default',
//   email TEXT DEFAULT '',
//   id_number TEXT DEFAULT '',
//   created_at TEXT DEFAULT '',
//   deferred_fee REAL DEFAULT 0.0,
//   continuous_cash_count INTEGER DEFAULT 0,
//   is_deleted INTEGER DEFAULT 0 -- Add this flag (0 = active, 1 = deleted)
// )  
//
//
//new
//  Future<int> softDeleteUser(int userId) async {
  //   final db = await instance.database;
  //   // Set is_deleted to 1 instead of deleting the row
  //   return await db.update(
  //     'users', 
  //     {'is_deleted': 1}, 
  //     where: 'id = ?', 
  //     whereArgs: [userId]
  //   );
  // } 
  //
  //  Future<Map<String, dynamic>?> login(String phone, String password, String role) async {
  //   final db = await instance.database;
  //   final hashedPassword = hashPassword(password);
  //   final maps = await db.query(
  //     'users',
  //     // Check that the user is NOT soft-deleted
  //     where: 'phone = ? AND password = ? AND role = ? AND is_deleted = 0',
  //     whereArgs: [phone, hashedPassword, role],
  //   );
  //   if (maps.isNotEmpty) return maps.first;
  //   return null;
  // }   
  //
  //adminpan
  //// Inside clientsList or workersList rendering builder:
//2118 final isDeleted = u['is_deleted'] == 1;

// // Next to the user's role badge:
//2185 if (isDeleted) 
//   Container(
//     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//     decoration: BoxDecoration(
//       color: Colors.grey.withOpacity(0.2),
//       borderRadius: BorderRadius.circular(5),
//     ),
//     child: const CustomText(
//       'DELETED',
//       color: Colors.grey,
//       fontSize: 10,
//       fontWeight: FontWeight.bold,
//     ),
//   ) 
//      
//


//cantstarttask
// Open your lib/screens/provider_screens/provider_tasks/provider_tasks.dart file.
// Search for the text bool _canCancelBooking. You will find it around Line 472. The method looks like this:
// dart


// bool _canCancelBooking(String bookingDate, String bookingTime) {
//   ...
// }
// Directly below the closing bracket } of the _canCancelBooking method (around Line 483), copy and paste this new helper code:
// dart


//   bool _isBookingTimeReached(String bookingDate, String bookingTime) {
//     try {
//       final startStr = bookingTime.split(' - ')[0].trim();
//       final parsedDate = DateFormat('dd MMM yyyy').parse(bookingDate);
//       final parsedTime = DateFormat('hh:mm a').parse(startStr);
//       final bookingStart = DateTime(parsedDate.year, parsedDate.month, parsedDate.day, parsedTime.hour, parsedTime.minute);
//       final now = DateTime.now();
      
//       // Allow starting up to 10 minutes early (recommended)
//       final earlyBufferStart = bookingStart.subtract(const Duration(minutes: 10));
//       return now.isAfter(earlyBufferStart);
//     } catch (e) {
//       return true;
//     }
//   }
// Step 2: Add validation to the "Start Job" button tap
// In the same file, search for the text onTap: () {.
// Locate the one that transitions the job status (around Line 633). It looks like this:
// dart


// onTap: () {
//   if (status == "ACCEPTED" || status == "PENDING") {
//     onStatusUpdate("STARTED");
//   } else if (status == "STARTED") {
//     onStatusUpdate("UNPAID");
//   }
// }
// Replace that entire block with the following updated version:
// dart


//                 onTap: () {
//                   if (status == "ACCEPTED" || status == "PENDING") {
//                     if (!_isBookingTimeReached(date, time)) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(
//                           content: Text("Cannot start job yet. Scheduled start time is: $date at ${time.split(' - ')[0]}"),
//                           backgroundColor: Colors.orange.shade800,
//                         ),
//                       );
//                       return;
//                     }
//                     onStatusUpdate("STARTED");
//                   } else if (status == "STARTED") {
//                     onStatusUpdate("UNPAID");
//                   }
//                 }






//hashpaymentcard
//dbhelper
  // Future<void> updateWorkerBankDetails({
  //   required int userId,
  //   required String bankName,
  //   required String cardHolder,
  //   required String cardType,
  //   required String cardNumber,
  //   required String expiryDate,
  //   required String cvv,
  // }) async {
  //   final db = await instance.database;
  //   await db.update('worker_details', {
  //     'bank_name': bankName,
  //     'card_holder': cardHolder,
  //     'card_type': cardType,
  //     // Hash the worker's card number and CVV
  //     'card_number': hashPassword(cardNumber), 
  //     'expiry_date': expiryDate,
  //     'cvv': hashPassword(cvv),
  //   }, where: 'user_id = ?', whereArgs: [userId]);
  // }










//donot pay if userhas no card details
// import 'dart:io';
// import 'package:animated_snack_bar/animated_snack_bar.dart';
// import 'package:day_night_time_picker/day_night_time_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:intl/intl.dart';

// import 'package:smart_workers/components/common_back_button.dart';
// import 'package:smart_workers/components/custom_button.dart';
// import 'package:smart_workers/components/custom_text.dart';

// import 'package:smart_workers/helpers/calendar.dart';
// import 'package:smart_workers/helpers/rating_bar.dart';
// import 'package:smart_workers/helpers/session_manager.dart';
// import 'package:smart_workers/helpers/snack_bar.dart';
// import 'package:smart_workers/helpers/time_selector.dart';
// import 'package:smart_workers/database/database_helper.dart';

// import 'package:smart_workers/screens/user_screens/about_services/widgets/customer_review_card.dart';
// import 'package:smart_workers/screens/user_screens/about_services/widgets/name_number_textfield.dart';
// import 'package:smart_workers/screens/user_screens/about_services/widgets/time_date_tile.dart';
// import 'package:smart_workers/utils/constants/app_colors.dart';

// class ProviderDetails extends StatefulWidget {
//   const ProviderDetails({required this.provider, super.key});

//   final Map<String, dynamic> provider;

//   @override
//   State<ProviderDetails> createState() => _ProviderDetailsState();
// }

// class _ProviderDetailsState extends State<ProviderDetails> {
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();

//   // User input states
//   String selectedDate = "Select Date";
//   String selectedTime = "Select Start Time";
//   String selectedEndTime = "Select End Time";

//   Time time = Time(hour: 10, minute: 00);
//   Time endTime = Time(hour: 12, minute: 00);

//   double workingHours = 0.0;
//   double totalPaymentAmount = 0.0;
//   String? _conflictError;

//   List<Map<String, dynamic>> _providerReviews = [];
//   double _avgRating = 0.0;
//   int _reviewCount = 0;
//   bool _loadingReviews = true;

//   @override
//   void initState() {
//     super.initState();
//     nameController.text = SessionManager.userName;
//     phoneController.text = SessionManager.userPhone;
//     _loadReviews();
//   }

//   void _resetInputFields() {
//     phoneController.text = SessionManager.userPhone;

//     setState(() {
//       selectedDate = "Select Date";
//       selectedTime = "Select Start Time";
//       selectedEndTime = "Select End Time";
//       time = Time(hour: 10, minute: 00);
//       endTime = Time(hour: 12, minute: 00);
//       workingHours = 0.0;
//       totalPaymentAmount = 0.0;
//       _conflictError = null;
//     });
//   }

//   int _parseTimeToMinutes(String timeStr) {
//     timeStr = timeStr.trim().replaceAll(RegExp(r'\s+'), ' ');
//     final parts = timeStr.split(' ');
//     if (parts.length < 2) return 0;

//     final timeParts = parts[0].split(':');
//     if (timeParts.length < 2) return 0;

//     int hour = int.tryParse(timeParts[0]) ?? 0;
//     int minute = int.tryParse(timeParts[1]) ?? 0;
//     String period = parts[1].toUpperCase();

//     if (period.contains('PM') && hour < 12) {
//       hour += 12;
//     } else if (period.contains('AM') && hour == 12) {
//       hour = 0;
//     }

//     return hour * 60 + minute;
//   }

//   Future<void> _checkAvailabilityConflict(StateSetter setModalState) async {
//     if (selectedDate == "Select Date" || selectedTime == "Select Start Time" || selectedEndTime == "Select End Time") {
//       setModalState(() {
//         _conflictError = null;
//       });
//       return;
//     }

//     final workerId = widget.provider['id'] ?? widget.provider['user_id'];
//     if (workerId == null) return;

//     final db = await DatabaseHelper.instance.database;

//     // Check daily limit of 10 appointments (excluding cancelled ones)
//     final List<Map<String, dynamic>> dailyBookings = await db.query(
//       'bookings',
//       where: 'worker_id = ? AND booking_date = ? AND status != ?',
//       whereArgs: [workerId, selectedDate, 'CANCELLED'],
//     );

//     if (dailyBookings.length >= 10) {
//       setModalState(() {
//         _conflictError = "This worker has reached the daily limit of 10 appointments on this date. Please select another date.";
//       });
//       return;
//     }

//     final List<Map<String, dynamic>> maps = await db.query(
//       'bookings',
//       where: 'worker_id = ? AND booking_date = ? AND (status = ? OR status = ?)',
//       whereArgs: [workerId, selectedDate, 'ACCEPTED', 'STARTED'],
//     );

//     if (maps.isEmpty) {
//       setModalState(() {
//         _conflictError = null;
//       });
//       return;
//     }

//     int selectedStart = time.hour * 60 + time.minute;
//     int selectedEnd = endTime.hour * 60 + endTime.minute;

//     for (var map in maps) {
//       final bookingTime = map['booking_time'] as String; // e.g. "10:00 AM - 12:00 PM (2.0 hrs)"
//       final parts = bookingTime.split(' - ');
//       if (parts.length >= 2) {
//         final startStr = parts[0].trim();
//         var endStr = parts[1].trim();
//         if (endStr.contains('(')) {
//           endStr = endStr.split('(')[0].trim();
//         }

//         int existingStart = _parseTimeToMinutes(startStr);
//         int existingEnd = _parseTimeToMinutes(endStr);

//         // Overlap formula: A < D and C < B
//         if (selectedStart < existingEnd && existingStart < selectedEnd) {
//           final serviceName = map['service_name'] ?? 'appointment';
//           setModalState(() {
//             _conflictError = "Conflict: Worker is already booked for $serviceName on this date from $startStr to $endStr.";
//           });
//           return;
//         }
//       }
//     }

//     setModalState(() {
//       _conflictError = null;
//     });
//   }

//   void _loadReviews() async {
//     final workerId = widget.provider['id'] ?? widget.provider['user_id'] ?? 2;
//     final list = await DatabaseHelper.instance.getReviewsForWorker(workerId);
    
//     double sum = 0.0;
//     for (var r in list) {
//       sum += (r['rating'] as num).toDouble();
//     }
//     double avg = list.isNotEmpty ? sum / list.length : (widget.provider['rating'] ?? 0.0);
    
//     if (!mounted) return;
//     setState(() {
//       _providerReviews = list;
//       _avgRating = avg;
//       _reviewCount = list.length;
//       _loadingReviews = false;
//     });
//   }

//   @override
//   void dispose() {
//     nameController.dispose();
//     phoneController.dispose();
//     super.dispose();
//   }

//   void clearBookingFields() {
//     nameController.text = SessionManager.userName;
//     phoneController.text = SessionManager.userPhone;

//     setState(() {
//       selectedDate = "Select Date";
//       selectedTime = "Select Start Time";
//       selectedEndTime = "Select End Time";
//       time = Time(hour: 10, minute: 00);
//       endTime = Time(hour: 12, minute: 00);
//       workingHours = 0.0;
//       totalPaymentAmount = 0.0;
//     });
//   }

//   void _calculateHoursAndPayment(StateSetter setModalState, String paymentMethod, double clientDeferredFee) {
//     if (selectedTime != "Select Start Time" && selectedEndTime != "Select End Time") {
//       final startMin = time.hour * 60 + time.minute;
//       final endMin = endTime.hour * 60 + endTime.minute;
//       final diff = endMin - startMin;

//       if (diff > 0) {
//         final hours = diff / 60.0;
//         final hourlyRateStr = widget.provider['hourly_rate'] ?? '1000 LKR/hr';
//         final cleanText = hourlyRateStr.replaceAll('Rs.', '').replaceAll('Rs', '').replaceAll('LKR', '').replaceAll('/hr', '').trim();
//         final numericPart = cleanText.replaceAll(RegExp(r'[^0-9.]'), '');
//         final rate = double.tryParse(numericPart) ?? 1000.0;

//         final basePay = hours * rate;

//         double fee = 0.0;
//         if (paymentMethod == 'Card') {
//           fee = (basePay * 0.05) + clientDeferredFee;
//         }

//         setModalState(() {
//           workingHours = hours;
//           totalPaymentAmount = basePay + fee;
//         });
//       } else {
//         setModalState(() {
//           workingHours = 0.0;
//           totalPaymentAmount = 0.0;
//         });
//       }
//     }
//   }

//   bool _isPastTime(Time selectedTime, String dateString) {
//     final now = DateTime.now();
//     final todayStr = DateFormat('dd MMM yyyy').format(now);
//     if (dateString == todayStr) {
//       final selectedDateTime = DateTime(
//         now.year,
//         now.month,
//         now.day,
//         selectedTime.hour,
//         selectedTime.minute,
//       );
//       return selectedDateTime.isBefore(now);
//     }
//     return false;
//   }

//   void _showBookingRegisteredDialog({
//     required BuildContext context,
//     required String paymentMethod,
//     required double amount,
//   }) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (dialogContext) {
//         return Dialog(
//           backgroundColor: Colors.transparent,
//           child: Container(
//             padding: const EdgeInsets.all(24),
//             decoration: BoxDecoration(
//               color: AppColors.beige,
//               borderRadius: BorderRadius.circular(20),
//               border: Border.all(color: AppColors.primaryColor, width: 2),
//               boxShadow: const [
//                 BoxShadow(
//                   color: Colors.black26,
//                   blurRadius: 10,
//                   offset: Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: Colors.green.shade50,
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                       color: Colors.green,
//                       width: 2,
//                     ),
//                   ),
//                   child: const Icon(
//                     Icons.check_circle_rounded,
//                     color: Colors.green,
//                     size: 50,
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 CustomText(
//                   "Booking Registered!",
//                   color: AppColors.primaryColor,
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 15),
//                 CustomText(
//                   paymentMethod == 'Cash'
//                       ? "Your booking for Rs. ${amount.toStringAsFixed(2)} has been successfully registered. Please pay in cash after the service is completed."
//                       : "Your booking for Rs. ${amount.toStringAsFixed(2)} has been registered. Card payment will be required after the worker completes the task.",
//                   color: AppColors.primaryColor.withOpacity(0.8),
//                   fontSize: 14,
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 24),
//                 CustomButton(
//                   containerColor: AppColors.primaryColor,
//                   color: AppColors.beige,
//                   text: "Great!",
//                   onTap: () {
//                     Navigator.pop(dialogContext); // Close dialog
//                     Navigator.pop(context); // Close booking sheet
//                     clearBookingFields();
//                   },
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   void _confirmBooking({
//     required String paymentMethod,
//     required String address,
//     required double basePayment,
//     required double clientFee,
//     required double providerFee,
//     required double clientDeferredFee,
//     required double providerDeferredFee,
//     required int clientCashCount,
//     required double hourlyRate,
//   }) async {
//     final customerName = nameController.text.trim();
//     final customerPhone = phoneController.text.trim();

//     final workerId = widget.provider['id'] ?? widget.provider['user_id'] ?? 2;
//     final serviceName = widget.provider['service_name'] ?? 'Gardener';

//     final bookingData = {
//       'user_id': SessionManager.userId,
//       'worker_id': workerId,
//       'service_name': serviceName,
//       'customer_name': customerName,
//       'customer_phone': customerPhone,
//       'booking_date': selectedDate,
//       'booking_time': "$selectedTime - $selectedEndTime (${workingHours.toStringAsFixed(1)} hrs)",
//       'total_payment': "Rs. ${totalPaymentAmount.toStringAsFixed(2)} ($paymentMethod)",
//       'status': 'PENDING',
//       'address': address,
//       'base_payment': basePayment,
//       'client_fee': clientFee,
//       'provider_fee': providerFee,
//       'hourly_rate': hourlyRate,
//     };

//     // Store in SQLite
//     await DatabaseHelper.instance.createBooking(bookingData);

//     // Update deferred balances and counts!
//     if (paymentMethod == 'Cash') {
//       final deferredCharge = basePayment * 0.05;
//       final newClientDeferred = clientDeferredFee + deferredCharge;
//       final newProviderDeferred = providerDeferredFee + deferredCharge;
//       final newCashCount = clientCashCount + 1;

//       await DatabaseHelper.instance.updateDeferredFeeAndCashCount(
//         userId: SessionManager.userId,
//         deferredFee: newClientDeferred,
//         continuousCashCount: newCashCount,
//       );
//       await DatabaseHelper.instance.updateDeferredFeeAndCashCount(
//         userId: workerId,
//         deferredFee: newProviderDeferred,
//         continuousCashCount: 0,
//       );
//     } else {
//       await DatabaseHelper.instance.updateDeferredFeeAndCashCount(
//         userId: SessionManager.userId,
//         deferredFee: 0.0,
//         continuousCashCount: 0,
//       );
//       await DatabaseHelper.instance.updateDeferredFeeAndCashCount(
//         userId: workerId,
//         deferredFee: 0.0,
//         continuousCashCount: 0,
//       );
//     }

//     if (!mounted) return;

//     // Show Success Dialog
//     _showBookingRegisteredDialog(
//       context: context,
//       paymentMethod: paymentMethod,
//       amount: totalPaymentAmount,
//     );
//   }

//   void _showAddAddressDialog(
//     BuildContext sheetContext,
//     StateSetter setModalState,
//     List<Map<String, dynamic>> userAddresses,
//     Function(List<Map<String, dynamic>> updatedAddresses, Map<String, dynamic> newAddress) onAddressAdded,
//   ) {
//     final TextEditingController addressTitleController = TextEditingController();
//     final TextEditingController addressContentController = TextEditingController();

//     showModalBottomSheet(
//       context: sheetContext,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (context) {
//         return Container(
//           padding: EdgeInsets.only(
//             left: 20,
//             right: 20,
//             top: 20,
//             bottom: MediaQuery.of(context).viewInsets.bottom + 20,
//           ),
//           decoration: BoxDecoration(
//             color: AppColors.beige,
//             borderRadius: const BorderRadius.only(
//               topLeft: Radius.circular(20),
//               topRight: Radius.circular(20),
//             ),
//           ),
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CustomText(
//                   "Add Address",
//                   color: AppColors.primaryColor,
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 const SizedBox(height: 15),
//                 TextField(
//                   controller: addressTitleController,
//                   style: const TextStyle(color: AppColors.primaryColor),
//                   decoration: const InputDecoration(
//                     labelText: "Address Title (e.g. Home, Work)",
//                     labelStyle: TextStyle(color: AppColors.ash),
//                     focusedBorder: UnderlineInputBorder(
//                       borderSide: BorderSide(color: AppColors.primaryColor),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 TextField(
//                   controller: addressContentController,
//                   style: const TextStyle(color: AppColors.primaryColor),
//                   decoration: const InputDecoration(
//                     labelText: "Full Address",
//                     labelStyle: TextStyle(color: AppColors.ash),
//                     focusedBorder: UnderlineInputBorder(
//                       borderSide: BorderSide(color: AppColors.primaryColor),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 Center(
//                   child: CustomButton(
//                     containerColor: AppColors.primaryColor,
//                     color: AppColors.beige,
//                     text: "Save Address",
//                     onTap: () async {
//                       final title = addressTitleController.text.trim();
//                       final addressStr = addressContentController.text.trim();

//                       if (title.isEmpty || addressStr.isEmpty) {
//                         SnackBarr.showSnackBar(context, "Please enter all fields.", type: AnimatedSnackBarType.warning);
//                         return;
//                       }

//                       final newAddrMap = {
//                         'user_id': SessionManager.userId,
//                         'title': title,
//                         'address': addressStr,
//                       };

//                       final newId = await DatabaseHelper.instance.addAddress(newAddrMap);
//                       final completeAddr = {
//                         'id': newId,
//                         'user_id': SessionManager.userId,
//                         'title': title,
//                         'address': addressStr,
//                       };

//                       final list = await DatabaseHelper.instance.getAddressesForUser(SessionManager.userId);
//                       onAddressAdded(list, completeAddr);
//                       if (context.mounted) {
//                         Navigator.pop(context);
//                         SnackBarr.showSnackBar(context, "Address added successfully!", type: AnimatedSnackBarType.success);
//                       }
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final name = widget.provider['name'] ?? 'John Silva';
//     final serviceName = widget.provider['service_name'] ?? 'Gardener';
//     final hourlyRate = widget.provider['hourly_rate'] ?? '1000 LKR/hr';
//     final bio = widget.provider['bio'] ?? 'I provide high-quality services including routine maintenance, specialized projects, and custom repairs.';

//     return Scaffold(
//       backgroundColor: AppColors.primaryColor,
//       body: SafeArea(
//         bottom: false,
//         child: Stack(
//           children: [
//             SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   SizedBox(
//                     height: 300,
//                     width: double.infinity,
//                     child: (() {
//                       final path = widget.provider['profile_picture'];
//                       if (path != null && path != 'default' && path.toString().isNotEmpty) {
//                         final file = File(path.toString());
//                         if (file.existsSync()) {
//                           return Image.file(
//                             file,
//                             fit: BoxFit.cover,
//                           );
//                         }
//                       }
//                       return Image.asset(
//                         "assets/icons/profile.png",
//                         fit: BoxFit.cover,
//                       );
//                     })(),
//                   ),

//                   Container(
//                     padding: const EdgeInsets.only(
//                       left: 15,
//                       right: 15,
//                       top: 25,
//                       bottom: 120,
//                     ),
//                     width: double.infinity,
//                     decoration: BoxDecoration(
//                       color: AppColors.beige,
//                       borderRadius: const BorderRadius.vertical(
//                         top: Radius.circular(40),
//                       ),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           mainAxisAlignment:
//                               MainAxisAlignment.spaceBetween,
//                           crossAxisAlignment:
//                               CrossAxisAlignment.start,
//                           children: [
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment:
//                                     CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     children: [
//                                       CustomText(
//                                         name,
//                                         color: AppColors.primaryColor,
//                                         fontSize: 20,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                       if (widget.provider['is_verified'] == 1) ...[
//                                         const SizedBox(width: 6),
//                                         const Icon(
//                                           Icons.verified_rounded,
//                                           color: Colors.green,
//                                           size: 18,
//                                         ),
//                                       ],
//                                     ],
//                                   ),

//                                   CustomText(
//                                     "$serviceName Specialist",
//                                     color: AppColors.ash,
//                                     fontSize: 15,
//                                     fontWeight: FontWeight.bold,
//                                   ),
                                  
//                                   // Display gender tag if present
//                                   (() {
//                                     final gender = widget.provider['gender'] ?? '';
//                                     if (gender.toString().isEmpty) {
//                                       return const SizedBox.shrink();
//                                     }
//                                     return Padding(
//                                       padding: const EdgeInsets.only(top: 4),
//                                       child: CustomText(
//                                         "Gender: $gender",
//                                         color: AppColors.ash,
//                                         fontSize: 13,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                     );
//                                   })(),
//                                 ],
//                               ),
//                             ),

//                             CustomText(
//                               "Rs. $hourlyRate",
//                               color: AppColors.primaryColor,
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ],
//                         ),

//                         const SizedBox(height: 25),

//                         CustomText(
//                           "Service Description",
//                           color: AppColors.primaryColor,
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),

//                         const SizedBox(height: 5),

//                         CustomText(
//                           bio,
//                           color: AppColors.ash,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),

//                         const SizedBox(height: 25),

//                         CustomText(
//                           "Ratings & Reviews",
//                           color: AppColors.primaryColor,
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),

//                         const SizedBox(height: 10),

//                         Container(
//                           padding: const EdgeInsets.all(15),
//                           decoration: BoxDecoration(
//                             color:
//                                 AppColors.primaryColor.withOpacity(
//                               0.2,
//                             ),
//                             borderRadius:
//                                 BorderRadius.circular(15),
//                           ),
//                           child: Row(
//                             crossAxisAlignment:
//                                 CrossAxisAlignment.center,
//                             children: [
//                               CustomText(
//                                 _avgRating.toStringAsFixed(1),
//                                 color: AppColors.primaryColor,
//                                 fontSize: 40,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               const SizedBox(width: 15),
//                               Column(
//                                 crossAxisAlignment:
//                                     CrossAxisAlignment.start,
//                                 children: [
//                                   CommonRatingBar(
//                                     initialRating: _avgRating,
//                                     itemSize: 18,
//                                     onRatingUpdate: (_) {},
//                                   ),
//                                   const SizedBox(height: 5),
//                                   CustomText(
//                                     "$_reviewCount Reviews",
//                                     color: AppColors.ash,
//                                     fontSize: 13,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),

//                         const SizedBox(height: 15),

//                         _loadingReviews
//                             ? const Center(child: CircularProgressIndicator())
//                             : _providerReviews.isEmpty
//                                 ? Center(
//                                     child: Padding(
//                                       padding: const EdgeInsets.symmetric(vertical: 20),
//                                       child: CustomText(
//                                         "No customer reviews yet.",
//                                         color: AppColors.ash,
//                                         fontSize: 14,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                   )
//                                 : ListView.builder(
//                                     shrinkWrap: true,
//                                     physics: const NeverScrollableScrollPhysics(),
//                                     itemCount: _providerReviews.length,
//                                     itemBuilder: (context, index) {
//                                       return CustomerReviewCard(review: _providerReviews[index]);
//                                     },
//                                   ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             Positioned(
//               top: 30,
//               left: 20,
//               child: CircleAvatar(
//                 radius: 20,
//                 backgroundColor: Colors.white,
//                 child: CommonBackButton(
//                   color: AppColors.primaryColor,
//                   size: 18,
//                 ),
//               ),
//             ),

//             Positioned(
//               bottom: 0,
//               left: 0,
//               right: 0,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 20,
//                   vertical: 15,
//                 ),
//                 color: AppColors.beige,
//                 child: SafeArea(
//                   top: false,
//                   child: CustomButton(
//                     text: "Book Service Now",
//                     containerColor: AppColors.primaryColor,
//                     color: AppColors.beige,
//                     onTap: () {
//                       _resetInputFields();
//                       List<Map<String, dynamic>> userAddresses = [];
//                       Map<String, dynamic>? selectedAddress;
//                       bool firstLoad = true;
//                       String selectedPaymentMethod = 'Card';
//                       double clientDeferredFee = 0.0;
//                       double providerDeferredFee = 0.0;
//                       int clientCashCount = 0;
//                       bool providerHasCardDetails = false;

//                       showModalBottomSheet(
//                         context: context,
//                         isScrollControlled: true,
//                         builder: (context) {
//                           return StatefulBuilder(
//                             builder: (context, setModalState) {
//                               if (firstLoad) {
//                                 firstLoad = false;
//                                 Future.wait([
//                                   DatabaseHelper.instance.getAddressesForUser(SessionManager.userId),
//                                   DatabaseHelper.instance.getUserById(SessionManager.userId),
//                                   DatabaseHelper.instance.getWorkerProfile(widget.provider['id'] ?? widget.provider['user_id'] ?? 2),
//                                 ]).then((results) {
//                                   final addrList = results[0] as List<Map<String, dynamic>>;
//                                   final clientUser = results[1] as Map<String, dynamic>?;
//                                   final providerProfile = results[2] as Map<String, dynamic>?;

//                                   setModalState(() {
//                                     userAddresses = List<Map<String, dynamic>>.from(addrList);
//                                     if (addrList.isNotEmpty) {
//                                       selectedAddress = addrList.first;
//                                     }
//                                     if (clientUser != null) {
//                                       clientDeferredFee = (clientUser['deferred_fee'] as num?)?.toDouble() ?? 0.0;
//                                       clientCashCount = (clientUser['continuous_cash_count'] as num?)?.toInt() ?? 0;
//                                       if (clientCashCount >= 2) {
//                                         selectedPaymentMethod = 'Card';
//                                       }
//                                     }
//                                     if (providerProfile != null) {
//                                       providerDeferredFee = (providerProfile['deferred_fee'] as num?)?.toDouble() ?? 0.0;
                                      
//                                       // Payout card validation check
//                                       final bank = providerProfile['bank_name'] ?? '';
//                                       final card = providerProfile['card_number'] ?? '';
//                                       providerHasCardDetails = bank.toString().trim().isNotEmpty && card.toString().trim().isNotEmpty;
                                      
//                                       // Force Cash if provider payout card is missing
//                                       if (!providerHasCardDetails) {
//                                         selectedPaymentMethod = 'Cash';
//                                       }
//                                     }
//                                     _calculateHoursAndPayment(setModalState, selectedPaymentMethod, clientDeferredFee);
//                                   });
//                                 });
//                               }

//                               return Padding(
//                                 padding: EdgeInsets.only(
//                                   bottom: MediaQuery.of(context).viewInsets.bottom,
//                                 ),
//                                 child: Container(
//                                   padding: const EdgeInsets.fromLTRB(15, 55, 15, 40),
//                                   decoration: BoxDecoration(
//                                     color: AppColors.beige,
//                                     borderRadius: BorderRadius.circular(40),
//                                   ),
//                                   child: SingleChildScrollView(
//                                     child: Column(
//                                       mainAxisSize: MainAxisSize.min,
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         CustomText(
//                                           "Complete your Booking",
//                                           color: AppColors.primaryColor,
//                                           fontSize: 20,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                         const SizedBox(height: 20),
//                                         NameNumberTextField(
//                                           icon: Icons.person,
//                                           hintText: "Your Name",
//                                           controller: nameController,
//                                         ),
//                                         NameNumberTextField(
//                                           icon: Icons.phone,
//                                           hintText: "Phone Number",
//                                           controller: phoneController,
//                                           keyboardType: TextInputType.phone,
//                                           maxLength: 10,
//                                           inputFormatters: [FilteringTextInputFormatter.digitsOnly],
//                                         ),
                                        
//                                          // Calendar date
//                                          InkWell(
//                                            onTap: () async {
//                                              final dates = await Calendar.showCalendar(context);
//                                              if (dates != null && dates.isNotEmpty && dates[0] != null) {
//                                                final pickedStr = DateFormat('dd MMM yyyy').format(dates[0]!);
//                                                final now = DateTime.now();
//                                                final todayStr = DateFormat('dd MMM yyyy').format(now);
                                               
//                                                if (pickedStr == todayStr) {
//                                                  if (!mounted) return;
//                                                  // Reset start time if it is in the past for today
//                                                  if (selectedTime != "Select Start Time" && _isPastTime(time, pickedStr)) {
//                                                    setModalState(() {
//                                                      selectedTime = "Select Start Time";
//                                                      time = Time(hour: now.hour + 1, minute: 0);
//                                                    });
//                                                    SnackBarr.showSnackBar(context, "Reset start time as it has already passed today.", type: AnimatedSnackBarType.warning);
//                                                  }
//                                                  // Reset end time if it is in the past for today
//                                                  if (selectedEndTime != "Select End Time" && _isPastTime(endTime, pickedStr)) {
//                                                    setModalState(() {
//                                                      selectedEndTime = "Select End Time";
//                                                      endTime = Time(hour: now.hour + 2, minute: 0);
//                                                    });
//                                                    SnackBarr.showSnackBar(context, "Reset end time as it has already passed today.", type: AnimatedSnackBarType.warning);
//                                                  }
//                                                  _calculateHoursAndPayment(setModalState, selectedPaymentMethod, clientDeferredFee);
//                                                }
                                               
//                                                setModalState(() {
//                                                  selectedDate = pickedStr;
//                                                });
//                                                _checkAvailabilityConflict(setModalState);
//                                              }
//                                            },
//                                            child: TimeDateTile(
//                                              icon: Icons.calendar_today_rounded,
//                                              text: selectedDate,
//                                            ),
//                                          ),

//                                          // Start Time
//                                          InkWell(
//                                            onTap: () {
//                                              TimePickerHelper.showTimePickerDialog(
//                                                context,
//                                                time: time,
//                                                onChange: (selected) {
//                                                  if (_isPastTime(selected, selectedDate)) {
//                                                    SnackBarr.showSnackBar(context, "Selected start time has already passed today.", type: AnimatedSnackBarType.warning);
//                                                    return;
//                                                  }
//                                                  setModalState(() {
//                                                    time = selected;
//                                                    selectedTime = "${selected.hourOfPeriod.toString().padLeft(2, '0')}:${selected.minute.toString().padLeft(2, '0')} ${selected.period == DayPeriod.am ? "AM" : "PM"}";
//                                                  });
//                                                  _calculateHoursAndPayment(setModalState, selectedPaymentMethod, clientDeferredFee);
//                                                  _checkAvailabilityConflict(setModalState);
//                                                },
//                                              );
//                                            },
//                                            child: TimeDateTile(
//                                              icon: Icons.access_time_rounded,
//                                              text: "Start: $selectedTime",
//                                            ),
//                                          ),

//                                          // End Time
//                                          InkWell(
//                                            onTap: () {
//                                              TimePickerHelper.showTimePickerDialog(
//                                                context,
//                                                time: endTime,
//                                                onChange: (selected) {
//                                                  if (_isPastTime(selected, selectedDate)) {
//                                                    SnackBarr.showSnackBar(context, "Selected end time has already passed today.", type: AnimatedSnackBarType.warning);
//                                                    return;
//                                                  }
//                                                  setModalState(() {
//                                                    endTime = selected;
//                                                    selectedEndTime = "${selected.hourOfPeriod.toString().padLeft(2, '0')}:${selected.minute.toString().padLeft(2, '0')} ${selected.period == DayPeriod.am ? "AM" : "PM"}";
//                                                  });
//                                                  _calculateHoursAndPayment(setModalState, selectedPaymentMethod, clientDeferredFee);
//                                                  _checkAvailabilityConflict(setModalState);
//                                                },
//                                              );
//                                            },
//                                            child: TimeDateTile(
//                                              icon: Icons.access_time_rounded,
//                                              text: "End: $selectedEndTime",
//                                            ),
//                                          ),

//                                          if (_conflictError != null) ...[
//                                            const SizedBox(height: 10),
//                                            Container(
//                                              padding: const EdgeInsets.all(12),
//                                              margin: const EdgeInsets.symmetric(horizontal: 10),
//                                              decoration: BoxDecoration(
//                                                color: Colors.red.shade50,
//                                                border: Border.all(color: Colors.red.shade200),
//                                                borderRadius: BorderRadius.circular(8),
//                                              ),
//                                              child: Row(
//                                                children: [
//                                                  const Icon(Icons.error_outline_rounded, color: Colors.red),
//                                                  const SizedBox(width: 10),
//                                                  Expanded(
//                                                    child: CustomText(
//                                                      _conflictError!,
//                                                      color: Colors.red.shade900,
//                                                      fontSize: 13,
//                                                      fontWeight: FontWeight.bold,
//                                                    ),
//                                                  ),
//                                                ],
//                                              ),
//                                            ),
//                                          ],

//                                          // Address selection block
//                                          const SizedBox(height: 20),
//                                          CustomText(
//                                            "Select Service Address",
//                                            color: AppColors.primaryColor,
//                                            fontSize: 16,
//                                            fontWeight: FontWeight.bold,
//                                          ),
//                                          const SizedBox(height: 10),
//                                          if (userAddresses.isEmpty) ...[
//                                            Center(
//                                              child: Column(
//                                                children: [
//                                                  CustomText(
//                                                    "No saved addresses.",
//                                                    color: AppColors.ash,
//                                                    fontSize: 13,
//                                                  ),
//                                                  const SizedBox(height: 5),
//                                                  TextButton.icon(
//                                                    onPressed: () => _showAddAddressDialog(context, setModalState, userAddresses, (updatedAddresses, newAddress) {
//                                                      setModalState(() {
//                                                        userAddresses.clear();
//                                                        userAddresses.addAll(updatedAddresses);
//                                                        selectedAddress = newAddress;
//                                                      });
//                                                    }),
//                                                    icon: Icon(Icons.add, color: AppColors.primaryColor),
//                                                    label: CustomText("Add New Address", color: AppColors.primaryColor, fontWeight: FontWeight.bold),
//                                                  ),
//                                                ],
//                                              ),
//                                            ),
//                                          ] else ...[
//                                            SizedBox(
//                                              height: 50,
//                                              child: ListView.builder(
//                                                scrollDirection: Axis.horizontal,
//                                                itemCount: userAddresses.length,
//                                                itemBuilder: (context, idx) {
//                                                   final addr = userAddresses[idx];
//                                                   final isSelected = selectedAddress?['id'] == addr['id'];
//                                                   final displayStr = "${addr['title']}: ${addr['address']}";

//                                                   return GestureDetector(
//                                                     onTap: () {
//                                                       setModalState(() {
//                                                         selectedAddress = addr;
//                                                       });
//                                                     },
//                                                     child: Container(
//                                                       margin: const EdgeInsets.only(right: 8),
//                                                       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                                                       decoration: BoxDecoration(
//                                                         color: isSelected ? AppColors.primaryColor : Colors.white,
//                                                         borderRadius: BorderRadius.circular(10),
//                                                         border: Border.all(color: AppColors.primaryColor),
//                                                       ),
//                                                       child: Center(
//                                                         child: CustomText(
//                                                           displayStr,
//                                                           color: isSelected ? Colors.white : AppColors.primaryColor,
//                                                           fontWeight: FontWeight.bold,
//                                                           fontSize: 13,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   );
//                                                },
//                                              ),
//                                            ),
//                                            const SizedBox(height: 10),
//                                            Center(
//                                              child: TextButton.icon(
//                                                onPressed: () => _showAddAddressDialog(context, setModalState, userAddresses, (updatedAddresses, newAddress) {
//                                                  setModalState(() {
//                                                    userAddresses.clear();
//                                                    userAddresses.addAll(updatedAddresses);
//                                                    selectedAddress = newAddress;
//                                                  });
//                                                }),
//                                                icon: Icon(Icons.add, color: AppColors.primaryColor, size: 18),
//                                                label: CustomText("Add Different Address", color: AppColors.primaryColor, fontWeight: FontWeight.bold, fontSize: 13),
//                                              ),
//                                            ),
//                                          ],

//                                          const SizedBox(height: 15),

//                                          Row(
//                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                            children: [
//                                              CustomText(
//                                                "Working Hours",
//                                                color: AppColors.primaryColor,
//                                                fontSize: 15,
//                                                fontWeight: FontWeight.bold,
//                                              ),
//                                              CustomText(
//                                                "${workingHours.toStringAsFixed(1)} hrs",
//                                                color: AppColors.primaryColor,
//                                                fontSize: 15,
//                                                fontWeight: FontWeight.bold,
//                                              ),
//                                            ],
//                                          ),

//                                          Row(
//                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                            children: [
//                                              CustomText(
//                                                selectedPaymentMethod == 'Card' && clientDeferredFee > 0
//                                                    ? "Platform Fee (5% + Deferred)"
//                                                    : "Platform Fee (5%)",
//                                                color: AppColors.primaryColor,
//                                                fontSize: 15,
//                                                fontWeight: FontWeight.bold,
//                                              ),
//                                              CustomText(
//                                                "Rs. ${(selectedPaymentMethod == 'Card' ? (workingHours * parseHourlyRate(widget.provider['hourly_rate'] ?? '1000') * 0.05 + clientDeferredFee) : 0.0).toStringAsFixed(2)}",
//                                                color: AppColors.primaryColor,
//                                                fontSize: 15,
//                                                fontWeight: FontWeight.bold,
//                                              ),
//                                            ],
//                                          ),

//                                          Row(
//                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                            children: [
//                                              CustomText(
//                                                "Total Payment",
//                                                color: AppColors.primaryColor,
//                                                fontSize: 15,
//                                                fontWeight: FontWeight.bold,
//                                              ),
//                                              CustomText(
//                                                "Rs. ${totalPaymentAmount.toStringAsFixed(2)}",
//                                                color: AppColors.primaryColor,
//                                                fontSize: 16,
//                                                fontWeight: FontWeight.bold,
//                                              ),
//                                            ],
//                                          ),
//                                         const SizedBox(height: 20),

//                                         CustomText(
//                                           "Select Payment Method",
//                                           color: AppColors.primaryColor,
//                                           fontSize: 16,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                         const SizedBox(height: 10),
//                                         Row(
//                                           children: [
//                                             Expanded(
//                                               child: GestureDetector(
//                                                 onTap: !providerHasCardDetails
//                                                     ? null // Disable if provider payout info is missing
//                                                     : () {
//                                                         setModalState(() {
//                                                           selectedPaymentMethod = 'Card';
//                                                           _calculateHoursAndPayment(setModalState, 'Card', clientDeferredFee);
//                                                         });
//                                                       },
//                                                 child: Container(
//                                                   padding: const EdgeInsets.symmetric(vertical: 12),
//                                                   decoration: BoxDecoration(
//                                                     color: !providerHasCardDetails
//                                                         ? Colors.grey.shade100 // Greyed out if disabled
//                                                         : (selectedPaymentMethod == 'Card' ? AppColors.primaryColor : Colors.white),
//                                                     borderRadius: BorderRadius.circular(10),
//                                                     border: Border.all(
//                                                       color: !providerHasCardDetails ? Colors.grey.shade300 : AppColors.primaryColor
//                                                     ),
//                                                   ),
//                                                   child: Row(
//                                                     mainAxisAlignment: MainAxisAlignment.center,
//                                                     children: [
//                                                       Icon(
//                                                         Icons.credit_card_rounded,
//                                                         color: !providerHasCardDetails
//                                                             ? Colors.grey
//                                                             : (selectedPaymentMethod == 'Card' ? Colors.white : AppColors.primaryColor),
//                                                         size: 18,
//                                                       ),
//                                                       const SizedBox(width: 8),
//                                                       CustomText(
//                                                         "Card",
//                                                         color: !providerHasCardDetails
//                                                             ? Colors.grey
//                                                             : (selectedPaymentMethod == 'Card' ? Colors.white : AppColors.primaryColor),
//                                                         fontWeight: FontWeight.bold,
//                                                         fontSize: 14,
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                             const SizedBox(width: 12),
//                                             Expanded(
//                                               child: GestureDetector(
//                                                 onTap: clientCashCount >= 2
//                                                     ? null
//                                                     : () {
//                                                         setModalState(() {
//                                                           selectedPaymentMethod = 'Cash';
//                                                           _calculateHoursAndPayment(setModalState, 'Cash', clientDeferredFee);
//                                                         });
//                                                       },
//                                                 child: Container(
//                                                   padding: const EdgeInsets.symmetric(vertical: 12),
//                                                   decoration: BoxDecoration(
//                                                     color: clientCashCount >= 2
//                                                         ? Colors.grey.shade100
//                                                         : (selectedPaymentMethod == 'Cash' ? AppColors.primaryColor : Colors.white),
//                                                     borderRadius: BorderRadius.circular(10),
//                                                     border: Border.all(color: clientCashCount >= 2 ? Colors.grey.shade300 : AppColors.primaryColor),
//                                                   ),
//                                                   child: Row(
//                                                     mainAxisAlignment: MainAxisAlignment.center,
//                                                     children: [
//                                                       Icon(
//                                                         Icons.payments_rounded,
//                                                         color: clientCashCount >= 2
//                                                             ? Colors.grey
//                                                             : (selectedPaymentMethod == 'Cash' ? Colors.white : AppColors.primaryColor),
//                                                         size: 18,
//                                                       ),
//                                                       const SizedBox(width: 8),
//                                                       CustomText(
//                                                         "Cash",
//                                                         color: clientCashCount >= 2
//                                                             ? Colors.grey
//                                                             : (selectedPaymentMethod == 'Cash' ? Colors.white : AppColors.primaryColor),
//                                                         fontWeight: FontWeight.bold,
//                                                         fontSize: 14,
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                         ),
                                        
//                                         if (!providerHasCardDetails) ...[
//                                           const SizedBox(height: 8),
//                                           CustomText(
//                                             "Card disabled: This provider has not set up their payout card details.",
//                                             color: Colors.red.shade900,
//                                             fontSize: 11,
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ],
//                                         if (clientCashCount >= 2) ...[
//                                           const SizedBox(height: 8),
//                                           CustomText(
//                                             "Cash disabled: Max 2 consecutive cash bookings reached. Use Card to reset.",
//                                             color: Colors.red.shade900,
//                                             fontSize: 11,
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ],
//                                         const SizedBox(height: 20),

//                                         if (selectedPaymentMethod == 'Card') ...[
//                                           Container(
//                                             width: double.infinity,
//                                             padding: const EdgeInsets.all(15),
//                                             decoration: BoxDecoration(
//                                               color: AppColors.primaryColor.withOpacity(0.08),
//                                               borderRadius: BorderRadius.circular(12),
//                                               border: Border.all(color: AppColors.primaryColor.withOpacity(0.2)),
//                                             ),
//                                             child: Row(
//                                               children: [
//                                                 Icon(Icons.info_outline_rounded, color: AppColors.primaryColor, size: 20),
//                                                 const SizedBox(width: 12),
//                                                 Expanded(
//                                                   child: CustomText(
//                                                     "Card payment: You will be prompted to enter your payment card details after the worker has completed the job.",
//                                                     color: AppColors.primaryColor,
//                                                     fontSize: 13,
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ] else ...[
//                                           Container(
//                                             width: double.infinity,
//                                             padding: const EdgeInsets.all(15),
//                                             decoration: BoxDecoration(
//                                               color: AppColors.primaryColor.withOpacity(0.08),
//                                               borderRadius: BorderRadius.circular(12),
//                                               border: Border.all(color: AppColors.primaryColor.withOpacity(0.2)),
//                                             ),
//                                             child: Row(
//                                               children: [
//                                                 Icon(Icons.info_outline_rounded, color: AppColors.primaryColor, size: 20),
//                                                 const SizedBox(width: 12),
//                                                 Expanded(
//                                                   child: CustomText(
//                                                     "Cash payment: You will pay the provider directly in cash upon job completion.",
//                                                     color: AppColors.primaryColor,
//                                                     fontSize: 13,
//                                                     fontWeight: FontWeight.w500,
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ],

//                                         const SizedBox(height: 25),

//                                         Align(
//                                           alignment: Alignment.bottomCenter,
//                                           child: CustomButton(
//                                             text: "Confirm Booking",
//                                             containerColor: AppColors.primaryColor,
//                                             color: AppColors.beige,
//                                             onTap: () {
//                                               if (nameController.text.trim().isEmpty || 
//                                                   phoneController.text.trim().isEmpty || 
//                                                   selectedDate == "Select Date" || 
//                                                   selectedTime == "Select Start Time" || 
//                                                   selectedEndTime == "Select End Time") {
//                                                 SnackBarr.showSnackBar(context, "Please complete name, phone, date, start and end times first.", type: AnimatedSnackBarType.warning);
//                                                 return;
//                                               }
                                              
//                                               final phoneStr = phoneController.text.trim();
//                                               if (phoneStr.length != 10 || !RegExp(r'^\d{10}$').hasMatch(phoneStr)) {
//                                                 SnackBarr.showSnackBar(context, "Phone number must be exactly 10 digits.", type: AnimatedSnackBarType.warning);
//                                                 return;
//                                               }
//                                               if (_conflictError != null) {
//                                                 SnackBarr.showSnackBar(context, _conflictError!, type: AnimatedSnackBarType.warning);
//                                                 return;
//                                               }
//                                               if (workingHours <= 0) {
//                                                 SnackBarr.showSnackBar(context, "End time must be after start time.", type: AnimatedSnackBarType.warning);
//                                                 return;
//                                               }

//                                               // Past Time validation for current day bookings
//                                               final now = DateTime.now();
//                                               final todayStr = DateFormat('dd MMM yyyy').format(now);
//                                               if (selectedDate == todayStr) {
//                                                 try {
//                                                   final timeParts = selectedTime.split(' ');
//                                                   final timeStr = timeParts[0]; // e.g. "10:30"
//                                                   final amPm = timeParts[1]; // e.g. "AM"
                                                  
//                                                   final hourMin = timeStr.split(':');
//                                                   int hour = int.parse(hourMin[0]);
//                                                   int minute = int.parse(hourMin[1]);
                                                  
//                                                   if (amPm == 'PM' && hour < 12) {
//                                                     hour += 12;
//                                                   } else if (amPm == 'AM' && hour == 12) {
//                                                     hour = 0;
//                                                   }
                                                  
//                                                   final selectedDateTime = DateTime(now.year, now.month, now.day, hour, minute);
//                                                   if (selectedDateTime.isBefore(now)) {
//                                                     SnackBarr.showSnackBar(context, "Selected start time has already passed today.", type: AnimatedSnackBarType.warning);
//                                                     return;
//                                                   }
//                                                 } catch (e) {
//                                                   // Fallback
//                                                 }
//                                               }

//                                               if (selectedAddress == null) {
//                                                 SnackBarr.showSnackBar(context, "Please add and select a service address.", type: AnimatedSnackBarType.warning);
//                                                 return;
//                                               }

//                                               if (selectedPaymentMethod == 'Card' && !providerHasCardDetails) {
//                                                 SnackBarr.showSnackBar(context, "Card payment is unavailable for this provider.", type: AnimatedSnackBarType.warning);
//                                                 return;
//                                               }
                                              
//                                               final rate = parseHourlyRate(widget.provider['hourly_rate'] ?? '1000');
//                                               final basePayment = workingHours * rate;
                                              
//                                               double clientFee = 0.0;
//                                               double providerFee = 0.0;
//                                               if (selectedPaymentMethod == 'Card') {
//                                                 clientFee = (basePayment * 0.05) + clientDeferredFee;
//                                                 providerFee = (basePayment * 0.05) + providerDeferredFee;
//                                               }

//                                               _confirmBooking(
//                                                 paymentMethod: selectedPaymentMethod,
//                                                 address: selectedAddress!['address'],
//                                                 basePayment: basePayment,
//                                                 clientFee: clientFee,
//                                                 providerFee: providerFee,
//                                                 clientDeferredFee: clientDeferredFee,
//                                                 providerDeferredFee: providerDeferredFee,
//                                                 clientCashCount: clientCashCount,
//                                                 hourlyRate: rate,
//                                               );
//                                             },
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               );
//                             },
//                           );
//                         },
//                       );
//                     },
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   double parseHourlyRate(String rateText) {
//     final cleanText = rateText.replaceAll('Rs.', '').replaceAll('Rs', '').replaceAll('LKR', '').replaceAll('/hr', '').trim();
//     final numericOnly = cleanText.replaceAll(RegExp(r'[^0-9.]'), '');
//     return double.tryParse(numericOnly) ?? 1000.0;
//   }
// }
























//after 3 booking discount
//business detail
// import 'package:flutter/material.dart';
// import 'package:smart_workers/components/custom_button.dart';
// import 'package:smart_workers/components/custom_text.dart';
// import 'package:smart_workers/components/custom_textfield.dart';
// import 'package:smart_workers/database/database_helper.dart';
// import 'package:smart_workers/helpers/session_manager.dart';
// import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/widgets/profile_tile_screen_header.dart';
// import 'package:smart_workers/utils/constants/app_colors.dart';

// class BusinessDetailsScreen extends StatefulWidget {
//   const BusinessDetailsScreen({super.key});

//   @override
//   State<BusinessDetailsScreen> createState() => _BusinessDetailsScreenState();
// }

// class _BusinessDetailsScreenState extends State<BusinessDetailsScreen> {
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _idController = TextEditingController();
//   final TextEditingController _locationController = TextEditingController();
//   final TextEditingController _radiusController = TextEditingController();
//   final TextEditingController _bioController = TextEditingController();
//   final TextEditingController _genderController = TextEditingController(); // Added controller

//   final List<String> _availableServices = [];

//   final Map<String, Map<String, String>> _serviceDetails = {};

//   final Map<String, TextEditingController> _experienceControllers = {};
//   final Map<String, TextEditingController> _rateControllers = {};
//   final Map<String, TextEditingController> _locationControllers = {};
//   final Map<String, TextEditingController> _radiusControllers = {};
//   final Map<String, TextEditingController> _descriptionControllers = {};

//   bool isEditing = false;
//   bool isVerified = true;
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadBusinessProfile();
//   }

//   void _loadBusinessProfile() async {
//     final dbServices = await DatabaseHelper.instance.getServices();
//     _availableServices.clear();
//     for (var s in dbServices) {
//       _availableServices.add(s['name'] as String);
//     }

//     final profile = await DatabaseHelper.instance.getWorkerProfile(SessionManager.userId);
//     if (profile != null) {
//       _nameController.text = profile['name'] ?? '';
//       _idController.text = profile['id_number'] ?? '';
//       _locationController.text = profile['location'] ?? '';
//       _radiusController.text = profile['travel_radius'] ?? '';
//       _bioController.text = profile['bio'] ?? '';
//       _genderController.text = profile['gender'] ?? ''; // Initialize gender field
//       isVerified = profile['is_verified'] == 1;

//       _serviceDetails.clear();
//       final servicesList = profile['services'] as List<Map<String, dynamic>>?;
//       if (servicesList != null) {
//         for (var item in servicesList) {
//           final sName = item['service_name'] as String;
//           _serviceDetails[sName] = {
//             "experience": item['experience'] ?? '1 Year',
//             "rate": item['hourly_rate'] ?? '1500 LKR/hr',
//             "location": item['location'] ?? 'Not Provided',
//             "travel_radius": item['travel_radius'] ?? '0 km',
//             "description": item['description'] ?? 'No description provided yet.',
//           };
//           if (!_availableServices.contains(sName)) {
//             _availableServices.add(sName);
//           }
//         }
//       }
//     }

//     _experienceControllers.forEach((_, controller) => controller.dispose());
//     _rateControllers.forEach((_, controller) => controller.dispose());
//     _locationControllers.forEach((_, controller) => controller.dispose());
//     _radiusControllers.forEach((_, controller) => controller.dispose());
//     _descriptionControllers.forEach((_, controller) => controller.dispose());

//     _experienceControllers.clear();
//     _rateControllers.clear();
//     _locationControllers.clear();
//     _radiusControllers.clear();
//     _descriptionControllers.clear();

//     _serviceDetails.forEach((service, details) {
//       _experienceControllers[service] = TextEditingController(text: details["experience"]);
//       _rateControllers[service] = TextEditingController(text: details["rate"]);
//       _locationControllers[service] = TextEditingController(text: details["location"]);
//       _radiusControllers[service] = TextEditingController(text: details["travel_radius"]);
//       _descriptionControllers[service] = TextEditingController(text: details["description"]);
//     });

//     setState(() {
//       _isLoading = false;
//     });
//   }

//   @override
//   void dispose() {
//     _nameController.dispose();
//     _idController.dispose();
//     _locationController.dispose();
//     _radiusController.dispose();
//     _bioController.dispose();
//     _genderController.dispose(); // Dispose gender controller
//     _experienceControllers.forEach((_, controller) => controller.dispose());
//     _rateControllers.forEach((_, controller) => controller.dispose());
//     _locationControllers.forEach((_, controller) => controller.dispose());
//     _radiusControllers.forEach((_, controller) => controller.dispose());
//     _descriptionControllers.forEach((_, controller) => controller.dispose());
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.primaryColor,
//       body: SafeArea(
//         child: _isLoading
//             ? const Center(child: CircularProgressIndicator())
//             : SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     ProfileTileScreenHeader(text: "Business Details"),
                    
//                     const SizedBox(height: 10),

//                     Container(
//                       padding: const EdgeInsets.only(top: 20, left: 20, right: 20, bottom: 30),
//                       margin: const EdgeInsets.symmetric(horizontal: 10),
//                       decoration: BoxDecoration(
//                         color: AppColors.beige,
//                         borderRadius: BorderRadius.circular(15),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           CustomText(
//                             isEditing ? "Update Your Business Information" : "Your Public Business Profile",
//                             color: AppColors.primaryColor,
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                           Divider(
//                             height: 30,
//                             color: AppColors.darkBrown,
//                             thickness: 1,
//                           ),

//                           if (!isEditing) ...[
//                             infoTileWithWidget(
//                               Icons.verified_user_rounded,
//                               "Identity Verification",
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     children: [
//                                       CustomText(
//                                         _nameController.text,
//                                         fontSize: 15,
//                                         fontWeight: FontWeight.bold,
//                                         color: AppColors.primaryColor,
//                                       ),
//                                       const SizedBox(width: 8),
//                                       if (isVerified)
//                                         Container(
//                                           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//                                           decoration: BoxDecoration(
//                                             color: Colors.green.withOpacity(0.2),
//                                             borderRadius: BorderRadius.circular(12),
//                                           ),
//                                           child: const Row(
//                                             children: [
//                                               Icon(Icons.check_circle, color: Colors.green, size: 12),
//                                               SizedBox(width: 4),
//                                               CustomText("Verified", fontSize: 11, color: Colors.green, fontWeight: FontWeight.bold),
//                                             ],
//                                           ),
//                                         ),
//                                     ],
//                                   ),
//                                   const SizedBox(height: 4),
//                                   CustomText(
//                                     "Gender: ${_genderController.text}", // Display Gender in preview mode
//                                     fontSize: 13,
//                                     color: AppColors.ash,
//                                   ),
//                                   const SizedBox(height: 4),
//                                   CustomText(
//                                     "ID: ${_idController.text}",
//                                     fontSize: 13,
//                                     color: AppColors.ash,
//                                   ),
//                                 ],
//                               ),
//                             ),

//                             const SizedBox(height: 10),
//                             const Divider(color: Colors.white),
//                             const SizedBox(height: 10),

//                             infoTileWithWidget(
//                                Icons.work_outline_rounded, 
//                                "Offered Services & Pricing breakdown", 
//                                _serviceDetails.isEmpty
//                                    ? CustomText("No services selected yet.", fontSize: 14, color: AppColors.primaryColor)
//                                    : Column(
//                                        crossAxisAlignment: CrossAxisAlignment.start,
//                                        children: _serviceDetails.entries.map((entry) {
//                                          final sName = entry.key;
//                                          final exp = entry.value['experience'] ?? '1 Year';
//                                          final rate = entry.value['rate'] ?? '1500 LKR/hr';
//                                          final loc = entry.value['location'] ?? 'Not Provided';
//                                          final rad = entry.value['travel_radius'] ?? '0 km';
//                                          final desc = entry.value['description'] ?? 'No description provided yet.';
                                         
//                                          return Container(
//                                            margin: const EdgeInsets.only(bottom: 15),
//                                            padding: const EdgeInsets.all(12),
//                                            decoration: BoxDecoration(
//                                              color: AppColors.primaryColor.withOpacity(0.05),
//                                              borderRadius: BorderRadius.circular(12),
//                                              border: Border.all(color: AppColors.primaryColor.withOpacity(0.15)),
//                                            ),
//                                            child: Column(
//                                              crossAxisAlignment: CrossAxisAlignment.start,
//                                              children: [
//                                                Row(
//                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                                  children: [
//                                                    Chip(
//                                                      label: CustomText(sName, fontSize: 13, color: AppColors.beige, fontWeight: FontWeight.bold),
//                                                      backgroundColor: AppColors.primaryColor,
//                                                      side: BorderSide.none,
//                                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//                                                    ),
//                                                    CustomText(
//                                                      "$exp  •  $rate",
//                                                      fontSize: 13,
//                                                      fontWeight: FontWeight.bold,
//                                                      color: AppColors.primaryColor,
//                                                    ),
//                                                  ],
//                                                ),
//                                                const Divider(height: 16),
//                                                Row(
//                                                  children: [
//                                                    Icon(Icons.location_on_outlined, size: 14, color: AppColors.primaryColor),
//                                                    const SizedBox(width: 6),
//                                                    Expanded(
//                                                      child: CustomText("Location: $loc", fontSize: 13, color: AppColors.primaryColor),
//                                                    ),
//                                                  ],
//                                                ),
//                                                const SizedBox(height: 6),
//                                                Row(
//                                                  children: [
//                                                    Icon(Icons.explore_outlined, size: 14, color: AppColors.primaryColor),
//                                                    const SizedBox(width: 6),
//                                                    Expanded(
//                                                      child: CustomText("Travel Radius: $rad", fontSize: 13, color: AppColors.primaryColor),
//                                                    ),
//                                                  ],
//                                                ),
//                                                const SizedBox(height: 6),
//                                                Row(
//                                                  crossAxisAlignment: CrossAxisAlignment.start,
//                                                  children: [
//                                                    Icon(Icons.description_outlined, size: 14, color: AppColors.primaryColor),
//                                                    const SizedBox(width: 6),
//                                                    Expanded(
//                                                      child: CustomText(
//                                                        "About: $desc",
//                                                        fontSize: 13,
//                                                        color: AppColors.primaryColor.withOpacity(0.85),
//                                                      ),
//                                                    ),
//                                                  ],
//                                                ),
//                                              ],
//                                            ),
//                                          );
//                                        }).toList(),
//                                      ),
//                              ),

//                             const SizedBox(height: 10),
//                             const Divider(color: Colors.white),
//                             const SizedBox(height: 10),

//                             infoTileWithWidget(
//                               Icons.map_rounded,
//                               "Service Coverage",
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     children: [
//                                       Icon(Icons.location_on_outlined, size: 16, color: AppColors.primaryColor),
//                                       const SizedBox(width: 6),
//                                       CustomText("Location: ${_locationController.text}", fontSize: 14, color: AppColors.primaryColor),
//                                     ],
//                                   ),
//                                   const SizedBox(height: 6),
//                                   Row(
//                                     children: [
//                                       Icon(Icons.explore_outlined, size: 16, color: AppColors.primaryColor),
//                                       const SizedBox(width: 6),
//                                       CustomText("Travel Radius: ${_radiusController.text}", fontSize: 14, color: AppColors.primaryColor),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),

//                             const SizedBox(height: 10),
//                             const Divider(color: Colors.white),
//                             const SizedBox(height: 10),
                           
//                             CustomText("Business About / Bio", fontSize: 12, color: AppColors.ash),
//                             const SizedBox(height: 5),
//                             Container(
//                               width: double.infinity,
//                               padding: const EdgeInsets.all(12),
//                               decoration: BoxDecoration(
//                                 color: AppColors.primaryColor.withOpacity(0.05),
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: CustomText(
//                                 _bioController.text.isEmpty ? "No bio provided yet." : _bioController.text,
//                                 fontSize: 14,
//                                 color: AppColors.primaryColor,
//                               ),
//                             ),
//                           ] 
                          
//                           else ...[
//                             CustomTextField(
//                               controller: _nameController,
//                               hintText: "Enter your full name",
//                               labelText: "Full Name",
//                               color: AppColors.primaryColor,
//                               containerColor: AppColors.beige,
//                               icon: Icons.person_outline_rounded,
//                             ),

//                             const SizedBox(height: 15),

//                             CustomTextField(
//                               controller: _idController,
//                               hintText: "Enter ID or Passport number",
//                               labelText: "ID Number",
//                               color: AppColors.primaryColor,
//                               containerColor: AppColors.beige,
//                               icon: Icons.badge_outlined,
//                             ),

//                             const SizedBox(height: 15),

//                             CustomTextField(
//                               controller: _genderController, // Added Gender input field in edit mode
//                               hintText: "Enter Gender",
//                               labelText: "Gender",
//                               color: AppColors.primaryColor,
//                               containerColor: AppColors.beige,
//                               icon: Icons.badge_outlined,
//                             ),

//                             const SizedBox(height: 20),
//                             const Divider(color: Colors.white),
//                             const SizedBox(height: 10),

//                             CustomText("Select Your Services", fontSize: 13, color: AppColors.ash),
//                             const SizedBox(height: 8),
//                             Wrap(
//                               spacing: 8,
//                               runSpacing: 4,
//                               children: _availableServices.map((service) {
//                                 final isSelected = _serviceDetails.containsKey(service);
//                                 return FilterChip(
//                                   label: CustomText(
//                                     service, 
//                                     fontSize: 13,
//                                     color: isSelected ? AppColors.beige : AppColors.darkBrown
//                                   ),
//                                   selected: isSelected,
//                                   selectedColor: AppColors.primaryColor,
//                                   backgroundColor: Colors.transparent,
//                                   checkmarkColor: AppColors.beige,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(8),
//                                     side: BorderSide(color: AppColors.primaryColor, width: 1),
//                                   ),
//                                   onSelected: (bool selected) {
//                                      setState(() {
//                                        if (selected) {
//                                          _serviceDetails[service] = {
//                                            "experience": "1 Year",
//                                            "rate": "1500 LKR/hr",
//                                            "location": "Not Provided",
//                                            "travel_radius": "0 km",
//                                            "description": "No description provided yet.",
//                                          };
//                                          _experienceControllers[service] = TextEditingController(text: "1 Year");
//                                          _rateControllers[service] = TextEditingController(text: "1500 LKR/hr");
//                                          _locationControllers[service] = TextEditingController(text: "Not Provided");
//                                          _radiusControllers[service] = TextEditingController(text: "0 km");
//                                          _descriptionControllers[service] = TextEditingController(text: "No description provided yet.");
//                                        } else {
//                                          _serviceDetails.remove(service);
//                                          _experienceControllers[service]?.dispose();
//                                          _rateControllers[service]?.dispose();
//                                          _locationControllers[service]?.dispose();
//                                          _radiusControllers[service]?.dispose();
//                                          _descriptionControllers[service]?.dispose();
//                                          _experienceControllers.remove(service);
//                                          _rateControllers.remove(service);
//                                          _locationControllers.remove(service);
//                                          _radiusControllers.remove(service);
//                                          _descriptionControllers.remove(service);
//                                        }
//                                      });
//                                    },
//                                 );
//                               }).toList(),
//                             ),
                            
//                             const SizedBox(height: 20),
//                             const Divider(color: Colors.white),
//                             const SizedBox(height: 10),

//                             if (_serviceDetails.isNotEmpty) ...[
//                                ..._serviceDetails.keys.map((service) {
//                                  if (!_experienceControllers.containsKey(service)) {
//                                    _experienceControllers[service] = TextEditingController(text: _serviceDetails[service]?["experience"] ?? "1 Year");
//                                  }
//                                  if (!_rateControllers.containsKey(service)) {
//                                    _rateControllers[service] = TextEditingController(text: _serviceDetails[service]?["rate"] ?? "1500 LKR/hr");
//                                  }
//                                  if (!_locationControllers.containsKey(service)) {
//                                    _locationControllers[service] = TextEditingController(text: _serviceDetails[service]?["location"] ?? "Not Provided");
//                                  }
//                                  if (!_radiusControllers.containsKey(service)) {
//                                    _radiusControllers[service] = TextEditingController(text: _serviceDetails[service]?["travel_radius"] ?? "0 km");
//                                  }
//                                  if (!_descriptionControllers.containsKey(service)) {
//                                    _descriptionControllers[service] = TextEditingController(text: _serviceDetails[service]?["description"] ?? "No description provided yet.");
//                                  }

//                                  return Container(
//                                    margin: const EdgeInsets.only(bottom: 20),
//                                    padding: const EdgeInsets.all(12),
//                                    decoration: BoxDecoration(
//                                      border: Border.all(color: AppColors.primaryColor.withOpacity(0.2)),
//                                      borderRadius: BorderRadius.circular(10),
//                                    ),
//                                    child: Column(
//                                      crossAxisAlignment: CrossAxisAlignment.start,
//                                      children: [
//                                        CustomText(
//                                          "$service Details", 
//                                          fontWeight: FontWeight.bold, 
//                                          fontSize: 14, 
//                                          color: AppColors.primaryColor
//                                        ),
//                                        const SizedBox(height: 12),
//                                        CustomTextField(
//                                          controller: _experienceControllers[service]!,
//                                          hintText: "e.g., 3 Years",
//                                          labelText: "Experience Level",
//                                          color: AppColors.primaryColor,
//                                          containerColor: AppColors.beige,
//                                          icon: Icons.timeline_rounded,
//                                        ),
//                                        const SizedBox(height: 10),
//                                        CustomTextField(
//                                          controller: _rateControllers[service]!,
//                                          hintText: "e.g., 2500 LKR/hr",
//                                          labelText: "Hourly Pricing Rate",
//                                          color: AppColors.primaryColor,
//                                          containerColor: AppColors.beige,
//                                          icon: Icons.payments_outlined,
//                                        ),
//                                        const SizedBox(height: 10),
//                                        CustomTextField(
//                                          controller: _locationControllers[service]!,
//                                          hintText: "e.g., Colombo, Sri Lanka",
//                                          labelText: "Base Location",
//                                          color: AppColors.primaryColor,
//                                          containerColor: AppColors.beige,
//                                          icon: Icons.location_on_outlined,
//                                        ),
//                                        const SizedBox(height: 10),
//                                        CustomTextField(
//                                          controller: _radiusControllers[service]!,
//                                          hintText: "e.g., 20 km",
//                                          labelText: "Travel Radius",
//                                          color: AppColors.primaryColor,
//                                          containerColor: AppColors.beige,
//                                          icon: Icons.explore_outlined,
//                                        ),
//                                        const SizedBox(height: 10),
//                                        CustomTextField(
//                                          controller: _descriptionControllers[service]!,
//                                          hintText: "About your $service service...",
//                                          labelText: "Service Description / Bio",
//                                          color: AppColors.primaryColor,
//                                          containerColor: AppColors.beige,
//                                          icon: Icons.description_outlined,
//                                        ),
//                                      ],
//                                    ),
//                                  );
//                                }),
//                              ],
//                           ],

//                           const SizedBox(height: 40),

//                           Center(
//                             child: CustomButton(
//                               text: isEditing ? "Update business profile" : "Edit business profile",
//                               onTap: () async {
//                                 if (isEditing) {
//                                   // Validation check: ID Number is required
//                                   final idVal = _idController.text.trim();
//                                   if (idVal.isEmpty) {
//                                     ScaffoldMessenger.of(context).showSnackBar(
//                                       const SnackBar(
//                                         content: Text("ID Number is required."),
//                                         backgroundColor: Colors.red,
//                                       ),
//                                     );
//                                     return;
//                                   }

//                                   // Validation check: Base Location, Travel Radius, Experience, Rate are mandatory and must follow numeric rules
//                                   for (var service in _serviceDetails.keys) {
//                                     final loc = _locationControllers[service]?.text.trim() ?? '';
//                                     final rad = _radiusControllers[service]?.text.trim() ?? '';
//                                     final exp = _experienceControllers[service]?.text.trim() ?? '';
//                                     final rate = _rateControllers[service]?.text.trim() ?? '';

//                                     if (loc.isEmpty || loc.toLowerCase() == 'not provided') {
//                                       ScaffoldMessenger.of(context).showSnackBar(
//                                         SnackBar(
//                                           content: Text("Base Location is required for $service."),
//                                           backgroundColor: Colors.red,
//                                         ),
//                                       );
//                                       return;
//                                     }

//                                     // Validate Experience (number only)
//                                     final expClean = exp.toLowerCase().replaceAll('years', '').replaceAll('year', '').trim();
//                                     final isExpNumeric = RegExp(r'^\d+$').hasMatch(expClean);
//                                     if (!isExpNumeric) {
//                                       ScaffoldMessenger.of(context).showSnackBar(
//                                         SnackBar(
//                                           content: Text("Experience level for $service must be a number (e.g. 1 or 5)."),
//                                           backgroundColor: Colors.red,
//                                         ),
//                                       );
//                                       return;
//                                     }

//                                     // Validate Travel Radius (number only)
//                                     final radClean = rad.toLowerCase().replaceAll('km', '').trim();
//                                     final isRadNumeric = RegExp(r'^\d+$').hasMatch(radClean);
//                                     if (!isRadNumeric || radClean == '0') {
//                                       ScaffoldMessenger.of(context).showSnackBar(
//                                         SnackBar(
//                                           content: Text("Travel Radius is required and must be a number for $service (e.g. 10 or 15)."),
//                                           backgroundColor: Colors.red,
//                                         ),
//                                       );
//                                       return;
//                                     }

//                                     // Validate Pricing Rate (number only)
//                                     final rateClean = rate.toLowerCase()
//                                         .replaceAll('lkr/hr', '')
//                                         .replaceAll('lkr', '')
//                                         .replaceAll('rs.', '')
//                                         .replaceAll('rs', '')
//                                         .replaceAll('/hr', '')
//                                         .trim();
//                                     final isRateNumeric = RegExp(r'^\d+(\.\d+)?$').hasMatch(rateClean);
//                                     if (!isRateNumeric) {
//                                       ScaffoldMessenger.of(context).showSnackBar(
//                                         SnackBar(
//                                           content: Text("Hourly Pricing Rate for $service must be a number (e.g. 1500)."),
//                                           backgroundColor: Colors.red,
//                                         ),
//                                       );
//                                       return;
//                                     }
//                                   }

//                                   Map<String, Map<String, String>> updatedDetails = {};
                                  
//                                   _serviceDetails.forEach((service, _) {
//                                     if (_experienceControllers.containsKey(service) &&
//                                         _rateControllers.containsKey(service) &&
//                                         _locationControllers.containsKey(service) &&
//                                         _radiusControllers.containsKey(service) &&
//                                         _descriptionControllers.containsKey(service)) {
                                      
//                                       String rawLoc = _locationControllers[service]!.text.trim();
//                                       if (rawLoc.isNotEmpty && !rawLoc.toLowerCase().contains("sri lanka")) {
//                                         rawLoc = "$rawLoc, Sri Lanka";
//                                         _locationControllers[service]!.text = rawLoc;
//                                       }

//                                       // Format Experience
//                                       final expClean = _experienceControllers[service]!.text.toLowerCase()
//                                           .replaceAll('years', '')
//                                           .replaceAll('year', '')
//                                           .trim();
//                                       final intValue = int.tryParse(expClean) ?? 1;
//                                       final formattedExp = intValue == 1 ? "$intValue Year" : "$intValue Years";
//                                       _experienceControllers[service]!.text = formattedExp;

//                                       // Format Travel Radius
//                                       final radClean = _radiusControllers[service]!.text.toLowerCase()
//                                           .replaceAll('km', '')
//                                           .trim();
//                                       final formattedRad = "$radClean km";
//                                       _radiusControllers[service]!.text = formattedRad;

//                                       // Format Pricing Rate
//                                       final rateClean = _rateControllers[service]!.text.toLowerCase()
//                                           .replaceAll('lkr/hr', '')
//                                           .replaceAll('lkr', '')
//                                           .replaceAll('rs.', '')
//                                           .replaceAll('rs', '')
//                                           .replaceAll('/hr', '')
//                                           .trim();
//                                       final formattedRate = "$rateClean LKR/hr";
//                                       _rateControllers[service]!.text = formattedRate;

//                                       updatedDetails[service] = {
//                                         "experience": formattedExp,
//                                         "rate": formattedRate,
//                                         "location": rawLoc,
//                                         "travel_radius": formattedRad,
//                                         "description": _descriptionControllers[service]!.text.trim(),
//                                       };
//                                     }
//                                   });

//                                   // Update SQLite
//                                   await DatabaseHelper.instance.updateWorkerDetails(
//                                     userId: SessionManager.userId,
//                                     name: _nameController.text.trim(),
//                                     idNumber: _idController.text.trim(),
//                                     gender: _genderController.text.trim(), // Added the missing gender argument
//                                     location: updatedDetails.values.isNotEmpty ? updatedDetails.values.first['location']! : 'Not Provided',
//                                     travelRadius: updatedDetails.values.isNotEmpty ? updatedDetails.values.first['travel_radius']! : '0 km',
//                                     bio: updatedDetails.values.isNotEmpty ? updatedDetails.values.first['description']! : 'No bio',
//                                     services: updatedDetails,
//                                   );

//                                   setState(() {
//                                     _serviceDetails.clear();
//                                     _serviceDetails.addAll(updatedDetails);
//                                     isEditing = false;
//                                   });

//                                   ScaffoldMessenger.of(context).showSnackBar(
//                                     const SnackBar(content: Text("Business profile updated successfully!")),
//                                   );
//                                 } else {
//                                   setState(() {
//                                     isEditing = true;
//                                   });
//                                 }
//                               },
//                               color: AppColors.beige,
//                               containerColor: AppColors.primaryColor,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                   ],
//                 ),
//               ),
//       ),
//     );
//   }

//   Widget infoTileWithWidget(IconData icon, String label, Widget contentWidget) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: AppColors.primaryColor.withOpacity(0.1),
//               shape: BoxShape.circle,
//             ),
//             child: Icon(icon, color: AppColors.primaryColor, size: 20),
//           ),
//           const SizedBox(width: 15),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CustomText(label, fontSize: 12, color: AppColors.ash),
//                 const SizedBox(height: 8),
//                 contentWidget,
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }





//dbhelper
// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';
// import 'package:intl/intl.dart';
// import 'dart:convert';
// import 'package:crypto/crypto.dart';

// String hashPassword(String password) {
//   final bytes = utf8.encode(password);
//   final digest = sha256.convert(bytes);
//   return digest.toString();
// }

// class DatabaseHelper {
//   static final DatabaseHelper instance = DatabaseHelper._init();
//   static Database? _database;

//   DatabaseHelper._init();

//   Future<Database> get database async {
//     if (_database != null) return _database!;
//     _database = await _initDB('smart_workers.db');
//     return _database!;
//   }

//   Future<Database> _initDB(String filePath) async {
//     final dbPath = await getDatabasesPath();
//     final path = join(dbPath, filePath);

//     return await openDatabase(
//       path,
//       version: 17,
//       onCreate: _createDB,
//       onUpgrade: _upgradeDB,
//     );
//   }

//   Future _upgradeDB(Database db, int oldVersion, int newVersion) async {
//     await db.execute('DROP TABLE IF EXISTS active_session');
//     await db.execute('DROP TABLE IF EXISTS notifications');
//     await db.execute('DROP TABLE IF EXISTS messages');
//     await db.execute('DROP TABLE IF EXISTS bookings');
//     await db.execute('DROP TABLE IF EXISTS worker_services');
//     await db.execute('DROP TABLE IF EXISTS worker_details');
//     await db.execute('DROP TABLE IF EXISTS reviews');
//     await db.execute('DROP TABLE IF EXISTS user_cards');
//     await db.execute('DROP TABLE IF EXISTS user_addresses');
//     await db.execute('DROP TABLE IF EXISTS users');
//     await db.execute('DROP TABLE IF EXISTS services');
//     await _createDB(db, newVersion);
//   }

//   Future _createDB(Database db, int version) async {
//     const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
//     const textType = 'TEXT NOT NULL';
//     const textNullableType = 'TEXT';
//     const integerType = 'INTEGER NOT NULL';
//     const integerDefaultZero = 'INTEGER DEFAULT 0';
//     const realDefaultZero = 'REAL DEFAULT 0.0';

//     // Users table
//     await db.execute('''
//       CREATE TABLE users (
//         id $idType,
//         name $textType,
//         phone $textType UNIQUE,
//         password $textType,
//         role $textType,
//         profile_picture TEXT DEFAULT 'default',
//         email TEXT DEFAULT '',
//         id_number TEXT DEFAULT '',
//         created_at TEXT DEFAULT '',
//         deferred_fee REAL DEFAULT 0.0,
//         continuous_cash_count INTEGER DEFAULT 0
//       )
//     ''');

//     // Worker details table
//     await db.execute('''
//       CREATE TABLE worker_details (
//         id $idType,
//         user_id $integerType,
//         id_number $textNullableType,
//         location $textNullableType,
//         travel_radius $textNullableType,
//         bio $textNullableType,
//         rating $realDefaultZero,
//         reviews_count $integerDefaultZero,
//         is_verified INTEGER DEFAULT 0,
//         bank_name $textNullableType,
//         card_holder $textNullableType,
//         card_type $textNullableType,
//         card_number $textNullableType,
//         expiry_date $textNullableType,
//         cvv $textNullableType,
//         gender $textNullableType,
//         FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
//       )
//     ''');

//     // Worker services table
//     await db.execute('''
//       CREATE TABLE worker_services (
//         id $idType,
//         worker_id $integerType,
//         service_name $textType,
//         experience $textType,
//         hourly_rate $textType,
//         location TEXT DEFAULT 'Not Provided',
//         travel_radius TEXT DEFAULT '0 km',
//         description TEXT DEFAULT 'No description provided yet.',
//         FOREIGN KEY (worker_id) REFERENCES users (id) ON DELETE CASCADE
//       )
//     ''');

//     // Bookings table
//     await db.execute('''
//       CREATE TABLE bookings (
//         id $idType,
//         user_id $integerType,
//         worker_id $integerType,
//         service_name $textType,
//         customer_name $textType,
//         customer_phone $textType,
//         booking_date $textType,
//         booking_time $textType,
//         total_payment $textType,
//         status $textType DEFAULT 'PENDING',
//         payment_date TEXT,
//         address TEXT,
//         base_payment REAL DEFAULT 0.0,
//         client_fee REAL DEFAULT 0.0,
//         provider_fee REAL DEFAULT 0.0,
//         hourly_rate REAL DEFAULT 0.0,
//         extra_hours REAL DEFAULT 0.0,
//         FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
//         FOREIGN KEY (worker_id) REFERENCES users (id) ON DELETE CASCADE
//       )
//     ''');

//     // Messages table
//     await db.execute('''
//       CREATE TABLE messages (
//         id $idType,
//         sender_id $integerType,
//         receiver_id $integerType,
//         content $textType,
//         timestamp $integerType,
//         is_read INTEGER DEFAULT 0,
//         FOREIGN KEY (sender_id) REFERENCES users (id) ON DELETE CASCADE,
//         FOREIGN KEY (receiver_id) REFERENCES users (id) ON DELETE CASCADE
//       )
//     ''');

//     // Notifications table
//     await db.execute('''
//       CREATE TABLE notifications (
//         id $idType,
//         user_id $integerType,
//         title $textType,
//         content $textType,
//         timestamp $integerType,
//         is_read INTEGER DEFAULT 0,
//         FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
//       )
//     ''');

//     // Reviews table
//     await db.execute('''
//       CREATE TABLE reviews (
//         id $idType,
//         booking_id $integerType,
//         user_id $integerType,
//         worker_id $integerType,
//         rating REAL,
//         review_text $textType,
//         customer_name $textType,
//         timestamp $integerType,
//         FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
//         FOREIGN KEY (worker_id) REFERENCES users (id) ON DELETE CASCADE
//       )
//     ''');

//     // User cards table
//     await db.execute('''
//       CREATE TABLE user_cards (
//         id $idType,
//         user_id $integerType,
//         card_holder $textType,
//         card_type $textType,
//         card_number $textType,
//         expiry $textType,
//         cvv $textType,
//         FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
//       )
//     ''');

//     // User addresses table
//     await db.execute('''
//       CREATE TABLE user_addresses (
//         id $idType,
//         user_id $integerType,
//         title $textType,
//         address $textType,
//         FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
//       )
//     ''');

//     // Active session table
//     await db.execute('''
//       CREATE TABLE active_session (
//         id $idType,
//         user_id $integerType
//       )
//     ''');

//     // Services table
//     await db.execute('''
//       CREATE TABLE services (
//         id $idType,
//         name TEXT UNIQUE,
//         icon $textType
//       )
//     ''');

//     // Seed Initial Data
//     await _seedInitialData(db);
//   }

//   Future _seedInitialData(Database db) async {
//     // Seed default services
//     final services = [
//       {'name': 'Gardener', 'icon': 'assets/icons/gardner.png'},
//       {'name': 'Plumber', 'icon': 'assets/icons/plumber.png'},
//       {'name': 'Electrician', 'icon': 'assets/icons/electrician.png'},
//       {'name': 'Carpenter', 'icon': 'assets/icons/carpenter.png'},
//       {'name': 'Painter', 'icon': 'assets/icons/painter.png'},
//     ];

//     for (var s in services) {
//       await db.insert('services', s);
//     }
//   }

//   // --- GENERAL HELPER QUERIES ---

//   // Auth queries
//   Future<Map<String, dynamic>?> login(String phone, String password, String role) async {
//     final db = await instance.database;
//     final hashedPassword = hashPassword(password);
//     final maps = await db.query(
//       'users',
//       where: 'phone = ? AND password = ? AND role = ?',
//       whereArgs: [phone, hashedPassword, role],
//     );
//     if (maps.isNotEmpty) return maps.first;
//     return null;
//   }

//   Future<int> signup(Map<String, dynamic> userMap) async {
//     final db = await instance.database;
//     final userMapCopy = Map<String, dynamic>.from(userMap);
//     userMapCopy['password'] = hashPassword(userMap['password']);
//     userMapCopy['created_at'] = DateTime.now().toIso8601String().split('T')[0];
//     final id = await db.insert('users', userMapCopy);
    
//     // If the role is Smart Worker, initialize their worker_details
//     if (userMap['role'] == 'Smart Worker') {
//       await db.insert('worker_details', {
//         'user_id': id,
//         'location': 'Not Provided',
//         'travel_radius': '0 km',
//         'bio': 'No bio provided yet.',
//         'rating': 0.0,
//         'reviews_count': 0,
//         'is_verified': 0
//       });
//     }
//     return id;
//   }

//   Future<Map<String, dynamic>?> getUserById(int userId) async {
//     final db = await instance.database;
//     final list = await db.query('users', where: 'id = ?', whereArgs: [userId]);
//     if (list.isNotEmpty) return list.first;
//     return null;
//   }

//   Future<void> updateDeferredFeeAndCashCount({
//     required int userId,
//     required double deferredFee,
//     required int continuousCashCount,
//   }) async {
//     final db = await instance.database;
//     await db.update(
//       'users',
//       {
//         'deferred_fee': deferredFee,
//         'continuous_cash_count': continuousCashCount,
//       },
//       where: 'id = ?',
//       whereArgs: [userId],
//     );
//   }

//   // Service Provider Listing
//   Future<List<Map<String, dynamic>>> getProvidersByService(String serviceName) async {
//     final db = await instance.database;
//     return await db.rawQuery('''
//       SELECT u.id, u.name, u.phone, u.profile_picture, 
//              wd.id_number, wd.rating, wd.reviews_count, wd.is_verified, 
//              wd.gender,
//              ws.service_name, ws.experience, ws.hourly_rate,
//              ws.location, ws.travel_radius, ws.description AS bio
//       FROM users u
//       JOIN worker_details wd ON u.id = wd.user_id
//       JOIN worker_services ws ON u.id = ws.worker_id
//       WHERE ws.service_name = ?
//     ''', [serviceName]);
//   }

//   // Update Worker Business Details
//   Future<void> updateWorkerDetails({
//     required int userId,
//     required String name,
//     required String idNumber,
//     required String location,
//     required String travelRadius,
//     required String bio,
//     required String gender,
//     required Map<String, Map<String, String>> services,
//   }) async {
//     final db = await instance.database;
    
//     // 1. Update Name in Users table
//     await db.update('users', {'name': name}, where: 'id = ?', whereArgs: [userId]);

//     // 2. Update Worker details
//     await db.update('worker_details', {
//       'id_number': idNumber,
//       'location': location,
//       'travel_radius': travelRadius,
//       'bio': bio,
//       'gender': gender,
//     }, where: 'user_id = ?', whereArgs: [userId]);

//     // 3. Update Services: Remove all old services and insert new ones
//     await db.delete('worker_services', where: 'worker_id = ?', whereArgs: [userId]);
    
//     for (var entry in services.entries) {
//       await db.insert('worker_services', {
//         'worker_id': userId,
//         'service_name': entry.key,
//         'experience': entry.value['experience'] ?? '1 Year',
//         'hourly_rate': entry.value['rate'] ?? '1500 LKR/hr',
//         'location': entry.value['location'] ?? 'Not Provided',
//         'travel_radius': entry.value['travel_radius'] ?? '0 km',
//         'description': entry.value['description'] ?? 'No description provided yet.',
//       });
//     }
//   }

//   Future<Map<String, dynamic>?> getWorkerProfile(int userId) async {
//     final db = await instance.database;
//     final results = await db.rawQuery('''
//       SELECT u.name, u.phone, u.profile_picture, u.email,
//              wd.id_number, wd.location, wd.travel_radius, wd.bio, wd.rating, wd.reviews_count, wd.is_verified,
//              wd.bank_name, wd.card_holder, wd.card_type, wd.card_number, wd.expiry_date, wd.cvv, wd.gender
//       FROM users u
//       JOIN worker_details wd ON u.id = wd.user_id
//       WHERE u.id = ?
//     ''', [userId]);

//     if (results.isEmpty) return null;

//     final services = await db.query('worker_services', where: 'worker_id = ?', whereArgs: [userId]);
    
//     final profile = Map<String, dynamic>.from(results.first);
//     profile['services'] = services;
//     return profile;
//   }

//   // Booking CRUD
//   Future<int> createBooking(Map<String, dynamic> booking) async {
//     final db = await instance.database;
//     final bookingCopy = Map<String, dynamic>.from(booking);
//     if (!bookingCopy.containsKey('payment_date') || bookingCopy['payment_date'] == null) {
//       bookingCopy['payment_date'] = DateFormat('dd MMM yyyy').format(DateTime.now());
//     }
//     final id = await db.insert('bookings', bookingCopy);

//     // Auto-create a notification for the worker
//     await db.insert('notifications', {
//       'user_id': booking['worker_id'],
//       'title': 'New Booking Request',
//       'content': 'You have a new request for ${booking['service_name']} on ${booking['booking_date']} at ${booking['booking_time']}.',
//       'timestamp': DateTime.now().millisecondsSinceEpoch,
//       'is_read': 0
//     });

//     // Auto-create a notification for the customer (Client side)
//     await db.insert('notifications', {
//       'user_id': booking['user_id'],
//       'title': 'Booking Placed Successfully',
//       'content': 'Your booking for ${booking['service_name']} on ${booking['booking_date']} has been placed successfully.',
//       'timestamp': DateTime.now().millisecondsSinceEpoch,
//       'is_read': 0
//     });

//     return id;
//   }

//   /// Adds extra time to an active booking and notifies the customer.
//   Future<void> addExtraTime(int bookingId, double extraHours) async {
//     final db = await instance.database;
//     final rows = await db.query('bookings', where: 'id = ?', whereArgs: [bookingId]);
//     if (rows.isEmpty) return;
//     final booking = rows.first;

//     final hourlyRate = (booking['hourly_rate'] as num?)?.toDouble() ?? 0.0;
//     final prevExtraHours = (booking['extra_hours'] as num?)?.toDouble() ?? 0.0;
//     final prevBasePay = (booking['base_payment'] as num?)?.toDouble() ?? 0.0;
//     final prevClientFee = (booking['client_fee'] as num?)?.toDouble() ?? 0.0;
//     final totalPaymentStr = booking['total_payment']?.toString() ?? '';
//     final isCard = totalPaymentStr.contains('Card');
//     final paymentMethod = isCard ? 'Card' : 'Cash';

//     // Accumulate extra hours
//     final newExtraHours = prevExtraHours + extraHours;
//     final extraCharge = extraHours * hourlyRate;
//     final newBasePay = prevBasePay + extraCharge;

//     // Keep the client fee unchanged (do not add platform fee on the extra hours)
//     double newClientFee = prevClientFee;

//     final newTotal = newBasePay + newClientFee;
//     final newTotalPaymentStr = 'Rs. ${newTotal.toStringAsFixed(2)} ($paymentMethod)';

//     await db.update('bookings', {
//       'extra_hours': newExtraHours,
//       'base_payment': newBasePay,
//       'client_fee': newClientFee,
//       'total_payment': newTotalPaymentStr,
//     }, where: 'id = ?', whereArgs: [bookingId]);

//     // Notify the customer
//     final userId = booking['user_id'] as int?;
//     if (userId != null) {
//       await db.insert('notifications', {
//         'user_id': userId,
//         'title': '⏱ Extra Time Added',
//         'content': 'Your service provider added ${extraHours.toStringAsFixed(1)} extra hour(s). '
//             'Additional charge: Rs. ${extraCharge.toStringAsFixed(2)}. '
//             'New total: Rs. ${newTotal.toStringAsFixed(2)}.',
//         'timestamp': DateTime.now().millisecondsSinceEpoch,
//         'is_read': 0,
//       });
//     }
//   }

//   Future<List<Map<String, dynamic>>> getBookingsForUser(int userId, String status) async {
//     final db = await instance.database;
//     String query = '''
//       SELECT b.id, b.user_id, b.worker_id, b.service_name, b.customer_name, b.customer_phone, b.booking_date, b.booking_time, b.total_payment, b.status, b.payment_date, b.address,
//              b.base_payment, b.client_fee, b.provider_fee, b.hourly_rate, b.extra_hours,
//              w.name as worker_name, w.profile_picture as worker_profile_picture, wd.location as worker_location, wd.rating as worker_rating
//       FROM bookings b
//       LEFT JOIN users w ON b.worker_id = w.id
//       LEFT JOIN worker_details wd ON w.id = wd.user_id
//       WHERE b.user_id = ?
//     ''';
    
//     if (status != 'ALL') {
//       if (status == 'ONGOING') {
//         query += " AND (b.status = 'STARTED' OR b.status = 'UNPAID' OR b.status = 'ONGOING')";
//       } else if (status == 'PENDING') {
//         query += " AND (b.status = 'PENDING' OR b.status = 'ACCEPTED')";
//       } else {
//         query += " AND b.status = '$status'";
//       }
//     }

//     query += " ORDER BY b.id DESC";

//     return await db.rawQuery(query, [userId]);
//   }

//   Future<int> getActiveBookingCountForUser(int userId) async {
//     final db = await instance.database;
//     final result = await db.rawQuery(
//       "SELECT COUNT(*) as count FROM bookings WHERE user_id = ? AND status IN ('PENDING', 'ACCEPTED', 'ONGOING', 'STARTED', 'UNPAID')",
//       [userId]
//     );
//     return Sqflite.firstIntValue(result) ?? 0;
//   }

//   Future<List<Map<String, dynamic>>> getBookingsForWorker(int workerId, String status) async {
//     final db = await instance.database;
//     String query = '''
//       SELECT b.id, b.user_id, b.worker_id, b.service_name, b.customer_name, b.customer_phone, b.booking_date, b.booking_time, b.total_payment, b.status, b.payment_date, b.address,
//              b.base_payment, b.client_fee, b.provider_fee, b.hourly_rate, b.extra_hours,
//              c.name as customer_real_name, c.phone as customer_real_phone
//       FROM bookings b
//       LEFT JOIN users c ON b.user_id = c.id
//       WHERE b.worker_id = ?
//     ''';

//     if (status != 'ALL') {
//       query += " AND b.status = '$status'";
//     }

//     query += " ORDER BY b.id DESC";

//     return await db.rawQuery(query, [workerId]);
//   }

//   Future<void> updateBookingStatus(int bookingId, String newStatus, {String? cancelledBy}) async {
//     final db = await instance.database;
//     if (newStatus == 'COMPLETED') {
//       final todayStr = DateFormat('dd MMM yyyy').format(DateTime.now());
//       await db.update('bookings', {
//         'status': newStatus,
//         'payment_date': todayStr,
//       }, where: 'id = ?', whereArgs: [bookingId]);
//     } else {
//       await db.update('bookings', {'status': newStatus}, where: 'id = ?', whereArgs: [bookingId]);
//     }

//     final bookingList = await db.query('bookings', where: 'id = ?', whereArgs: [bookingId]);
//     if (bookingList.isNotEmpty) {
//       final booking = bookingList.first;
//       final totalPayment = booking['total_payment'] ?? '';

//       // If card payment and not yet refunded, perform automated simulation refund
//       final isCard = totalPayment.toString().contains('Card');
//       if (newStatus == 'CANCELLED' && isCard && !totalPayment.toString().contains('Refunded')) {
//         await db.update('bookings', {
//           'total_payment': "$totalPayment (Refunded)",
//         }, where: 'id = ?', whereArgs: [bookingId]);

//         // Insert Refund notification
//         await db.insert('notifications', {
//           'user_id': booking['user_id'],
//           'title': 'Refund Initiated',
//           'content': 'A full refund of $totalPayment has been initiated to your card for the cancelled booking of ${booking['service_name']}. The funds will appear in your account within 3-5 business days.',
//           'timestamp': DateTime.now().millisecondsSinceEpoch,
//           'is_read': 0
//         });
//       }
      
//       String customerContent = 'Your booking for ${booking['service_name']} is now $newStatus.';

//       if (newStatus == 'CANCELLED') {
//         if (cancelledBy == 'customer') {
//           // Notify the worker
//           await db.insert('notifications', {
//             'user_id': booking['worker_id'],
//             'title': 'Task Cancelled',
//             'content': 'Customer ${booking['customer_name']} has cancelled the booking.',
//             'timestamp': DateTime.now().millisecondsSinceEpoch,
//             'is_read': 0
//           });
//           // Also notify the customer
//           await db.insert('notifications', {
//             'user_id': booking['user_id'],
//             'title': 'Booking Cancelled',
//             'content': 'You have successfully cancelled your booking for ${booking['service_name']}.',
//             'timestamp': DateTime.now().millisecondsSinceEpoch,
//             'is_read': 0
//           });
//         } else if (cancelledBy == 'worker') {
//           // Notify the customer
//           await db.insert('notifications', {
//             'user_id': booking['user_id'],
//             'title': 'Booking Cancelled',
//             'content': 'The worker has cancelled your booking for ${booking['service_name']}.',
//             'timestamp': DateTime.now().millisecondsSinceEpoch,
//             'is_read': 0
//           });
//           // Also notify the worker
//           await db.insert('notifications', {
//             'user_id': booking['worker_id'],
//             'title': 'Task Cancelled',
//             'content': 'You have successfully cancelled the task request for ${booking['customer_name']}.',
//             'timestamp': DateTime.now().millisecondsSinceEpoch,
//             'is_read': 0
//           });
//         } else {
//           // Fallback if cancelledBy is not specified: notify both
//           await db.insert('notifications', {
//             'user_id': booking['worker_id'],
//             'title': 'Task Cancelled',
//             'content': 'The booking for ${booking['service_name']} has been cancelled.',
//             'timestamp': DateTime.now().millisecondsSinceEpoch,
//             'is_read': 0
//           });
//           await db.insert('notifications', {
//             'user_id': booking['user_id'],
//             'title': 'Booking Cancelled',
//             'content': 'Your booking for ${booking['service_name']} has been cancelled.',
//             'timestamp': DateTime.now().millisecondsSinceEpoch,
//             'is_read': 0
//           });
//         }
//       } else {
//         // Notify the customer
//         await db.insert('notifications', {
//           'user_id': booking['user_id'],
//           'title': 'Booking Status Update',
//           'content': customerContent,
//           'timestamp': DateTime.now().millisecondsSinceEpoch,
//           'is_read': 0
//         });

//         // Also notify the worker
//         await db.insert('notifications', {
//           'user_id': booking['worker_id'],
//           'title': 'Task Status Updated',
//           'content': 'You have updated task status for ${booking['customer_name']} to $newStatus.',
//           'timestamp': DateTime.now().millisecondsSinceEpoch,
//           'is_read': 0
//         });

//         if (newStatus == 'COMPLETED') {
//           // Only send immediate payment notifications if it was a Cash payment.
//           // Card payments trigger these notifications when the customer completes card payment post-job.
//           if (booking['total_payment'].toString().contains('Cash')) {
//             // Payment notification to worker
//             await db.insert('notifications', {
//               'user_id': booking['worker_id'],
//               'title': 'Payment Received',
//               'content': 'Customer ${booking['customer_name']} has paid ${booking['total_payment']}.',
//               'timestamp': DateTime.now().millisecondsSinceEpoch,
//               'is_read': 0
//             });

//             // Payment notification to customer
//             await db.insert('notifications', {
//               'user_id': booking['user_id'],
//               'title': 'Payment Completed',
//               'content': 'Your payment of ${booking['total_payment']} has been successfully completed.',
//               'timestamp': DateTime.now().millisecondsSinceEpoch,
//               'is_read': 0
//             });
//           }
//         }
//       }
//     }
//   }

//   Future<void> completeCardPayment(int bookingId, String updatedPayment) async {
//     final db = await instance.database;
//     final todayStr = DateFormat('dd MMM yyyy').format(DateTime.now());
//     await db.update(
//       'bookings', 
//       {
//         'total_payment': updatedPayment,
//         'status': 'COMPLETED',
//         'payment_date': todayStr,
//       }, 
//       where: 'id = ?', 
//       whereArgs: [bookingId]
//     );

//     final bookingList = await db.query('bookings', where: 'id = ?', whereArgs: [bookingId]);
//     if (bookingList.isNotEmpty) {
//       final booking = bookingList.first;

//       final basePay = (booking['base_payment'] as num?)?.toDouble() ?? 0.0;
//       final providerFee = (booking['provider_fee'] as num?)?.toDouble() ?? 0.0;
//       final netEarnings = basePay - providerFee;

//       // Payout notification to worker
//       await db.insert('notifications', {
//         'user_id': booking['worker_id'],
//         'title': 'Payment Received',
//         'content': 'Customer ${booking['customer_name']} has paid $updatedPayment.',
//         'timestamp': DateTime.now().millisecondsSinceEpoch,
//         'is_read': 0
//       });

//       // Platform charge notification to worker
//       if (providerFee > 0) {
//         await db.insert('notifications', {
//           'user_id': booking['worker_id'],
//           'title': 'Platform Charge Deducted',
//           'content': 'A platform fee of Rs. ${providerFee.toStringAsFixed(2)} was deducted. Your net earnings: Rs. ${netEarnings.toStringAsFixed(2)}.',
//           'timestamp': DateTime.now().millisecondsSinceEpoch,
//           'is_read': 0
//         });
//       }

//       // Receipt notification to customer
//       await db.insert('notifications', {
//         'user_id': booking['user_id'],
//         'title': 'Payment Completed',
//         'content': 'Your payment of $updatedPayment has been successfully completed.',
//         'timestamp': DateTime.now().millisecondsSinceEpoch,
//         'is_read': 0
//       });
//     }
//   }

//   Future<void> completeCashPayment(int bookingId, String updatedPayment) async {
//     final db = await instance.database;
//     final todayStr = DateFormat('dd MMM yyyy').format(DateTime.now());
//     await db.update(
//       'bookings', 
//       {
//         'total_payment': updatedPayment,
//         'status': 'COMPLETED',
//         'payment_date': todayStr,
//       }, 
//       where: 'id = ?', 
//       whereArgs: [bookingId]
//     );

//     final bookingList = await db.query('bookings', where: 'id = ?', whereArgs: [bookingId]);
//     if (bookingList.isNotEmpty) {
//       final booking = bookingList.first;

//       final basePay = (booking['base_payment'] as num?)?.toDouble() ?? 0.0;
//       final providerFee = (booking['provider_fee'] as num?)?.toDouble() ?? 0.0;
//       final netEarnings = basePay - providerFee;

//       // Payout notification to worker
//       await db.insert('notifications', {
//         'user_id': booking['worker_id'],
//         'title': 'Payment Confirmed',
//         'content': 'You confirmed cash payment of $updatedPayment.',
//         'timestamp': DateTime.now().millisecondsSinceEpoch,
//         'is_read': 0
//       });

//       // Platform charge notification to worker
//       if (providerFee > 0) {
//         await db.insert('notifications', {
//           'user_id': booking['worker_id'],
//           'title': 'Platform Charge Deducted',
//           'content': 'A platform fee of Rs. ${providerFee.toStringAsFixed(2)} was deducted. Your net earnings: Rs. ${netEarnings.toStringAsFixed(2)}.',
//           'timestamp': DateTime.now().millisecondsSinceEpoch,
//           'is_read': 0
//         });
//       }

//       // Receipt notification to customer
//       await db.insert('notifications', {
//         'user_id': booking['user_id'],
//         'title': 'Payment Completed',
//         'content': 'Your cash payment of $updatedPayment has been confirmed.',
//         'timestamp': DateTime.now().millisecondsSinceEpoch,
//         'is_read': 0
//       });
//     }
//   }

//   Future<void> requestCashPayment(int bookingId, String updatedPayment) async {
//     final db = await instance.database;
//     await db.update(
//       'bookings',
//       {'total_payment': updatedPayment},
//       where: 'id = ?',
//       whereArgs: [bookingId],
//     );
//   }

//   // Chats & Inbox Queries
//   Future<List<Map<String, dynamic>>> getMessagesBetween(int userA, int userB) async {
//     final db = await instance.database;
//     return await db.query(
//       'messages',
//       where: '(sender_id = ? AND receiver_id = ?) OR (sender_id = ? AND receiver_id = ?)',
//       whereArgs: [userA, userB, userB, userA],
//       orderBy: 'timestamp ASC',
//     );
//   }

//   Future<void> sendMessage(int senderId, int receiverId, String content) async {
//     final db = await instance.database;
//     await db.insert('messages', {
//       'sender_id': senderId,
//       'receiver_id': receiverId,
//       'content': content,
//       'timestamp': DateTime.now().millisecondsSinceEpoch,
//       'is_read': 0,
//     });
//   }

//   Future<void> markMessagesAsRead(int myUserId, int contactId) async {
//     final db = await instance.database;
//     await db.update(
//       'messages',
//       {'is_read': 1},
//       where: 'sender_id = ? AND receiver_id = ? AND is_read = 0',
//       whereArgs: [contactId, myUserId],
//     );
//   }

//   Future<int> getUnreadMessageCount(int userId) async {
//     final db = await instance.database;
//     final result = await db.rawQuery('''
//       SELECT COUNT(*) as count 
//       FROM messages 
//       WHERE receiver_id = ? AND is_read = 0
//     ''', [userId]);
//     return Sqflite.firstIntValue(result) ?? 0;
//   }

//   Future<List<Map<String, dynamic>>> getInboxFor(int userId) async {
//     final db = await instance.database;
//     // Get unique other users with whom we have exchanged messages
//     final result = await db.rawQuery('''
//       SELECT DISTINCT 
//         CASE WHEN sender_id = ? THEN receiver_id ELSE sender_id END as contact_id
//       FROM messages
//       WHERE sender_id = ? OR receiver_id = ?
//     ''', [userId, userId, userId]);

//     List<Map<String, dynamic>> inboxList = [];

//     for (var row in result) {
//       final contactId = row['contact_id'] as int;
      
//       // Fetch details of contact (including profile_picture)
//       String contactName = '';
//       String contactRole = '';
//       String contactProfilePic = 'default';

//       if (contactId == -99) {
//         contactName = "Customer Support";
//         contactRole = "Support";
//       } else if (contactId == -100) {
//         contactName = "Service Provider Support";
//         contactRole = "Support";
//       } else {
//         final contactUser = await db.query('users', columns: ['name', 'role', 'profile_picture'], where: 'id = ?', whereArgs: [contactId]);
//         if (contactUser.isEmpty) continue;
//         contactName = contactUser.first['name'] as String? ?? 'User $contactId';
//         contactRole = contactUser.first['role'] as String? ?? '';
//         contactProfilePic = contactUser.first['profile_picture'] as String? ?? 'default';
//       }

//       // Count unread messages from contactId to userId
//       final unreadResult = await db.rawQuery('''
//         SELECT COUNT(*) as count 
//         FROM messages 
//         WHERE sender_id = ? AND receiver_id = ? AND is_read = 0
//       ''', [contactId, userId]);
//       final unreadCount = Sqflite.firstIntValue(unreadResult) ?? 0;

//       // Fetch last message
//       final lastMsgResult = await db.query(
//         'messages',
//         where: '(sender_id = ? AND receiver_id = ?) OR (sender_id = ? AND receiver_id = ?)',
//         whereArgs: [userId, contactId, contactId, userId],
//         orderBy: 'timestamp DESC',
//         limit: 1
//       );

//       if (lastMsgResult.isNotEmpty) {
//         final lastMsg = lastMsgResult.first;
//         inboxList.add({
//           'contact_id': contactId,
//           'name': contactName,
//           'role': contactRole,
//           'profile_picture': contactProfilePic,
//           'last_message': lastMsg['content'],
//           'timestamp': lastMsg['timestamp'],
//           'unread_count': unreadCount,
//         });
//       }
//     }

//     // Sort inbox list by timestamp desc
//     inboxList.sort((a, b) => (b['timestamp'] as int).compareTo(a['timestamp'] as int));
//     return inboxList;
//   }

//   // Notifications
//   Future<List<Map<String, dynamic>>> getNotificationsFor(int userId) async {
//     final db = await instance.database;
//     return await db.query('notifications', where: 'user_id = ?', whereArgs: [userId], orderBy: 'timestamp DESC');
//   }

//   Future<void> markNotificationsAsRead(int userId) async {
//     final db = await instance.database;
//     await db.update('notifications', {'is_read': 1}, where: 'user_id = ?', whereArgs: [userId]);
//   }

//   // --- PASSWORD RESET ---
//   Future<bool> resetPassword(String phone, String newPassword) async {
//     final db = await instance.database;
//     final hashedPassword = hashPassword(newPassword);
//     final count = await db.update(
//       'users',
//       {'password': hashedPassword},
//       where: 'phone = ?',
//       whereArgs: [phone],
//     );
//     return count > 0;
//   }

//   // --- USER CARDS CRUD ---
//   Future<List<Map<String, dynamic>>> getCardsForUser(int userId) async {
//     final db = await instance.database;
//     return await db.query('user_cards', where: 'user_id = ?', whereArgs: [userId]);
//   }

//   Future<int> addCard(Map<String, dynamic> card) async {
//     final db = await instance.database;
//     return await db.insert('user_cards', card);
//   }

//   Future<int> deleteCard(int cardId) async {
//     final db = await instance.database;
//     return await db.delete('user_cards', where: 'id = ?', whereArgs: [cardId]);
//   }

//   // Count completed bookings for loyalty discounts
//   Future<int> getCompletedBookingsCount({required int userId, int? workerId}) async {
//     final db = await instance.database;
//     if (workerId != null) {
//       return Sqflite.firstIntValue(await db.rawQuery(
//         'SELECT COUNT(*) FROM bookings WHERE user_id = ? AND worker_id = ? AND status = "COMPLETED"',
//         [userId, workerId]
//       )) ?? 0;
//     } else {
//       return Sqflite.firstIntValue(await db.rawQuery(
//         'SELECT COUNT(*) FROM bookings WHERE user_id = ? AND status = "COMPLETED"',
//         [userId]
//       )) ?? 0;
//     }
//   }

//   // --- USER ADDRESSES CRUD ---
//   Future<List<Map<String, dynamic>>> getAddressesForUser(int userId) async {
//     final db = await instance.database;
//     return await db.query('user_addresses', where: 'user_id = ?', whereArgs: [userId]);
//   }

//   Future<int> addAddress(Map<String, dynamic> address) async {
//     final db = await instance.database;
//     return await db.insert('user_addresses', address);
//   }

//   Future<int> deleteAddress(int addressId) async {
//     final db = await instance.database;
//     return await db.delete('user_addresses', where: 'id = ?', whereArgs: [addressId]);
//   }

//   Future<int> updateAddress(int addressId, Map<String, dynamic> address) async {
//     final db = await instance.database;
//     return await db.update('user_addresses', address, where: 'id = ?', whereArgs: [addressId]);
//   }

//   // --- REVIEWS CRUD ---
//   Future<List<Map<String, dynamic>>> getReviewsForWorker(int workerId) async {
//     final db = await instance.database;
//     return await db.rawQuery('''
//       SELECT r.*, u.profile_picture as customer_profile_picture
//       FROM reviews r
//       LEFT JOIN users u ON r.user_id = u.id
//       WHERE r.worker_id = ?
//       ORDER BY r.timestamp DESC
//     ''', [workerId]);
//   }

//   Future<int> addReview(Map<String, dynamic> review) async {
//     final db = await instance.database;
//     final id = await db.insert('reviews', review);

//     // Auto-recalculate worker's average rating and count
//     final workerId = review['worker_id'];
//     final reviews = await db.query('reviews', columns: ['rating'], where: 'worker_id = ?', whereArgs: [workerId]);
//     if (reviews.isNotEmpty) {
//       double total = 0.0;
//       for (var r in reviews) {
//         total += (r['rating'] as num).toDouble();
//       }
//       double average = total / reviews.length;
//       await db.update('worker_details', {
//         'rating': average,
//         'reviews_count': reviews.length
//       }, where: 'user_id = ?', whereArgs: [workerId]);
//     }

//     // Auto-create notification for worker
//     await db.insert('notifications', {
//       'user_id': workerId,
//       'title': 'New Rating & Review',
//       'content': '${review['customer_name']} rated you ${review['rating']} stars: "${review['review_text']}"',
//       'timestamp': DateTime.now().millisecondsSinceEpoch,
//       'is_read': 0
//     });

//     return id;
//   }

//   // --- WORKER BANK DETAILS ---
//   Future<void> updateWorkerBankDetails({
//     required int userId,
//     required String bankName,
//     required String cardHolder,
//     required String cardType,
//     required String cardNumber,
//     required String expiryDate,
//     required String cvv,
//   }) async {
//     final db = await instance.database;
//     await db.update('worker_details', {
//       'bank_name': bankName,
//       'card_holder': cardHolder,
//       'card_type': cardType,
//       'card_number': cardNumber,
//       'expiry_date': expiryDate,
//       'cvv': cvv,
//     }, where: 'user_id = ?', whereArgs: [userId]);
//   }

//   // --- ACTIVE SESSION PERSISTENCE ---
//   Future<void> saveActiveSession(int userId) async {
//     final db = await instance.database;
//     await db.delete('active_session'); // Clear any previous session
//     await db.insert('active_session', {'user_id': userId});
//   }

//   Future<void> clearActiveSession() async {
//     final db = await instance.database;
//     await db.delete('active_session');
//   }

//   Future<Map<String, dynamic>?> getActiveSessionUser() async {
//     final db = await instance.database;
//     final List<Map<String, dynamic>> maps = await db.query('active_session');
//     if (maps.isNotEmpty) {
//       final userId = maps.first['user_id'];
//       final List<Map<String, dynamic>> userMaps = await db.query(
//         'users',
//         where: 'id = ?',
//         whereArgs: [userId],
//       );
//       if (userMaps.isNotEmpty) {
//         return userMaps.first;
//       }
//     }
//     return null;
//   }

//   Future<int> updateUserProfilePicture(int userId, String avatarType) async {
//     final db = await instance.database;
//     return await db.update(
//       'users',
//       {'profile_picture': avatarType},
//       where: 'id = ?',
//       whereArgs: [userId],
//     );
//   }

//   Future<int> updateUserPersonalInfo({
//     required int userId,
//     required String name,
//     required String email,
//     required String phone,
//     required String idNumber,
//   }) async {
//     final db = await instance.database;
//     return await db.update(
//       'users',
//       {
//         'name': name,
//         'email': email,
//         'phone': phone,
//         'id_number': idNumber,
//       },
//       where: 'id = ?',
//       whereArgs: [userId],
//     );
//   }

//   // --- ADMIN HELPER QUERIES ---

//   Future<List<Map<String, dynamic>>> getAllUsers() async {
//     final db = await instance.database;
//     return await db.rawQuery('''
//       SELECT u.*, 
//              wd.id_number, wd.location, wd.travel_radius, wd.bio, wd.rating, wd.reviews_count, wd.is_verified,
//              ws.service_name, ws.experience, ws.hourly_rate
//       FROM users u
//       LEFT JOIN worker_details wd ON u.id = wd.user_id
//       LEFT JOIN (
//         SELECT worker_id, 
//                GROUP_CONCAT(service_name, ', ') as service_name,
//                GROUP_CONCAT(experience, ', ') as experience,
//                GROUP_CONCAT(hourly_rate, ', ') as hourly_rate
//         FROM worker_services
//         GROUP BY worker_id
//       ) ws ON u.id = ws.worker_id
//       ORDER BY u.role DESC, u.name ASC
//     ''');
//   }

//   Future<void> updateWorkerVerification(int userId, int isVerified) async {
//     final db = await instance.database;
//     await db.update(
//       'worker_details',
//       {'is_verified': isVerified},
//       where: 'user_id = ?',
//       whereArgs: [userId],
//     );

//     if (isVerified == 1) {
//       await db.insert('notifications', {
//         'user_id': userId,
//         'title': 'Profile Verified! 🎉',
//         'content': 'Congratulations! Your professional business profile has been reviewed and verified by the admin. You now have the verified badge on your profile.',
//         'timestamp': DateTime.now().millisecondsSinceEpoch,
//         'is_read': 0,
//       });
//     } else {
//       await db.insert('notifications', {
//         'user_id': userId,
//         'title': 'Verification Status Update',
//         'content': 'Your professional verification status has been updated. Please contact support if you have any questions.',
//         'timestamp': DateTime.now().millisecondsSinceEpoch,
//         'is_read': 0,
//       });
//     }
//   }

//   Future<void> deleteUser(int userId) async {
//     final db = await instance.database;
//     await db.delete('users', where: 'id = ?', whereArgs: [userId]);
//     // Cascade deletes handle references in sub-tables automatically
//   }

//   Future<List<Map<String, dynamic>>> getAllBookings() async {
//     final db = await instance.database;
//     return await db.rawQuery('''
//       SELECT b.*, 
//              c.name as customer_real_name, 
//              w.name as worker_real_name
//       FROM bookings b
//       LEFT JOIN users c ON b.user_id = c.id
//       LEFT JOIN users w ON b.worker_id = w.id
//       ORDER BY b.id DESC
//     ''');
//   }

//   Future<List<Map<String, dynamic>>> getAllMessages() async {
//     final db = await instance.database;
//     return await db.rawQuery('''
//       SELECT m.*, 
//              s.name as sender_name, 
//              r.name as receiver_name
//       FROM messages m
//       LEFT JOIN users s ON m.sender_id = s.id
//       LEFT JOIN users r ON m.receiver_id = r.id
//       ORDER BY m.timestamp DESC
//     ''');
//   }

//   // --- SERVICE MANAGEMENT HELPER QUERIES ---

//   Future<List<Map<String, dynamic>>> getServices() async {
//     final db = await instance.database;
//     return await db.query('services', orderBy: 'name ASC');
//   }

//   Future<int> addService(String name, String icon) async {
//     final db = await instance.database;
//     final normalized = name.trim();
//     if (normalized.isEmpty) return -1;

//     // Case-insensitive check
//     final existing = await db.query(
//       'services',
//       where: 'LOWER(name) = ?',
//       whereArgs: [normalized.toLowerCase()],
//     );

//     if (existing.isNotEmpty) {
//       return -1;
//     }

//     return await db.insert('services', {
//       'name': normalized,
//       'icon': icon,
//     });
//   }

//   Future<int> deleteService(int id) async {
//     final db = await instance.database;
//     return await db.delete('services', where: 'id = ?', whereArgs: [id]);
//   }
// }


//provide details
// import 'dart:io';
// import 'package:animated_snack_bar/animated_snack_bar.dart';
// import 'package:day_night_time_picker/day_night_time_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:intl/intl.dart';

// import 'package:smart_workers/components/common_back_button.dart';
// import 'package:smart_workers/components/custom_button.dart';
// import 'package:smart_workers/components/custom_text.dart';

// import 'package:smart_workers/helpers/calendar.dart';
// import 'package:smart_workers/helpers/rating_bar.dart';
// import 'package:smart_workers/helpers/session_manager.dart';
// import 'package:smart_workers/helpers/snack_bar.dart';
// import 'package:smart_workers/helpers/time_selector.dart';
// import 'package:smart_workers/database/database_helper.dart';

// import 'package:smart_workers/screens/user_screens/about_services/widgets/customer_review_card.dart';
// import 'package:smart_workers/screens/user_screens/about_services/widgets/name_number_textfield.dart';
// import 'package:smart_workers/screens/user_screens/about_services/widgets/time_date_tile.dart';
// import 'package:smart_workers/utils/constants/app_colors.dart';

// class ProviderDetails extends StatefulWidget {
//   const ProviderDetails({required this.provider, super.key});

//   final Map<String, dynamic> provider;

//   @override
//   State<ProviderDetails> createState() => _ProviderDetailsState();
// }

// class _ProviderDetailsState extends State<ProviderDetails> {
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();

//   // User input states
//   String selectedDate = "Select Date";
//   String selectedTime = "Select Start Time";
//   String selectedEndTime = "Select End Time";

//   Time time = Time(hour: 10, minute: 00);
//   Time endTime = Time(hour: 12, minute: 00);

//   int completedBookingsCount = 0;
//   double workingHours = 0.0;
//   double totalPaymentAmount = 0.0;
//   String? _conflictError;

//   List<Map<String, dynamic>> _providerReviews = [];
//   double _avgRating = 0.0;
//   int _reviewCount = 0;
//   bool _loadingReviews = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadLoyaltyStats(); 
//     nameController.text = SessionManager.userName;
//     phoneController.text = SessionManager.userPhone;
//     _loadReviews();
//   }

//   void _loadLoyaltyStats() async {
//     final workerId = widget.provider['id'] ?? widget.provider['user_id'] ?? 2;
//     final count = await DatabaseHelper.instance.getCompletedBookingsCount(
//       userId: SessionManager.userId,
//       workerId: workerId,
//     );
//     setState(() {
//       completedBookingsCount = count;
//     });
//   }

//   void _resetInputFields() {
//     phoneController.text = SessionManager.userPhone;

//     setState(() {
//       selectedDate = "Select Date";
//       selectedTime = "Select Start Time";
//       selectedEndTime = "Select End Time";
//       time = Time(hour: 10, minute: 00);
//       endTime = Time(hour: 12, minute: 00);
//       workingHours = 0.0;
//       totalPaymentAmount = 0.0;
//       _conflictError = null;
//     });
//   }

//   int _parseTimeToMinutes(String timeStr) {
//     timeStr = timeStr.trim().replaceAll(RegExp(r'\s+'), ' ');
//     final parts = timeStr.split(' ');
//     if (parts.length < 2) return 0;

//     final timeParts = parts[0].split(':');
//     if (timeParts.length < 2) return 0;

//     int hour = int.tryParse(timeParts[0]) ?? 0;
//     int minute = int.tryParse(timeParts[1]) ?? 0;
//     String period = parts[1].toUpperCase();

//     if (period.contains('PM') && hour < 12) {
//       hour += 12;
//     } else if (period.contains('AM') && hour == 12) {
//       hour = 0;
//     }

//     return hour * 60 + minute;
//   }

//   Future<void> _checkAvailabilityConflict(StateSetter setModalState) async {
//     if (selectedDate == "Select Date" || selectedTime == "Select Start Time" || selectedEndTime == "Select End Time") {
//       setModalState(() {
//         _conflictError = null;
//       });
//       return;
//     }

//     final workerId = widget.provider['id'] ?? widget.provider['user_id'];
//     if (workerId == null) return;

//     final db = await DatabaseHelper.instance.database;

//     // Check daily limit of 10 appointments (excluding cancelled ones)
//     final List<Map<String, dynamic>> dailyBookings = await db.query(
//       'bookings',
//       where: 'worker_id = ? AND booking_date = ? AND status != ?',
//       whereArgs: [workerId, selectedDate, 'CANCELLED'],
//     );

//     if (dailyBookings.length >= 10) {
//       setModalState(() {
//         _conflictError = "This worker has reached the daily limit of 10 appointments on this date. Please select another date.";
//       });
//       return;
//     }

//     final List<Map<String, dynamic>> maps = await db.query(
//       'bookings',
//       where: 'worker_id = ? AND booking_date = ? AND (status = ? OR status = ?)',
//       whereArgs: [workerId, selectedDate, 'ACCEPTED', 'STARTED'],
//     );

//     if (maps.isEmpty) {
//       setModalState(() {
//         _conflictError = null;
//       });
//       return;
//     }

//     int selectedStart = time.hour * 60 + time.minute;
//     int selectedEnd = endTime.hour * 60 + endTime.minute;

//     for (var map in maps) {
//       final bookingTime = map['booking_time'] as String; // e.g. "10:00 AM - 12:00 PM (2.0 hrs)"
//       final parts = bookingTime.split(' - ');
//       if (parts.length >= 2) {
//         final startStr = parts[0].trim();
//         var endStr = parts[1].trim();
//         if (endStr.contains('(')) {
//           endStr = endStr.split('(')[0].trim();
//         }

//         int existingStart = _parseTimeToMinutes(startStr);
//         int existingEnd = _parseTimeToMinutes(endStr);

//         // Overlap formula: A < D and C < B
//         if (selectedStart < existingEnd && existingStart < selectedEnd) {
//           final serviceName = map['service_name'] ?? 'appointment';
//           setModalState(() {
//             _conflictError = "Conflict: Worker is already booked for $serviceName on this date from $startStr to $endStr.";
//           });
//           return;
//         }
//       }
//     }

//     setModalState(() {
//       _conflictError = null;
//     });
//   }

//   void _loadReviews() async {
//     final workerId = widget.provider['id'] ?? widget.provider['user_id'] ?? 2;
//     final list = await DatabaseHelper.instance.getReviewsForWorker(workerId);
    
//     double sum = 0.0;
//     for (var r in list) {
//       sum += (r['rating'] as num).toDouble();
//     }
//     double avg = list.isNotEmpty ? sum / list.length : (widget.provider['rating'] ?? 0.0);
    
//     if (!mounted) return;
//     setState(() {
//       _providerReviews = list;
//       _avgRating = avg;
//       _reviewCount = list.length;
//       _loadingReviews = false;
//     });
//   }

//   @override
//   void dispose() {
//     nameController.dispose();
//     phoneController.dispose();
//     super.dispose();
//   }

//   void clearBookingFields() {
//     nameController.text = SessionManager.userName;
//     phoneController.text = SessionManager.userPhone;

//     setState(() {
//       selectedDate = "Select Date";
//       selectedTime = "Select Start Time";
//       selectedEndTime = "Select End Time";
//       time = Time(hour: 10, minute: 00);
//       endTime = Time(hour: 12, minute: 00);
//       workingHours = 0.0;
//       totalPaymentAmount = 0.0;
//     });
//   }

//   void _calculateHoursAndPayment(StateSetter setModalState, String paymentMethod, double clientDeferredFee) {
//     if (selectedTime != "Select Start Time" && selectedEndTime != "Select End Time") {
//       final startMin = time.hour * 60 + time.minute;
//       final endMin = endTime.hour * 60 + endTime.minute;
//       final diff = endMin - startMin;

//       if (diff > 0) {
//         final hours = diff / 60.0;
//         final hourlyRateStr = widget.provider['hourly_rate'] ?? '1000 LKR/hr';
//         final cleanText = hourlyRateStr.replaceAll('Rs.', '').replaceAll('Rs', '').replaceAll('LKR', '').replaceAll('/hr', '').trim();
//         final numericPart = cleanText.replaceAll(RegExp(r'[^0-9.]'), '');
//         final rate = double.tryParse(numericPart) ?? 1000.0;

//         final rawBasePay = hours * rate;
        
//         // Apply the 10% loyalty discount calculation:
//         double discountPercent = 0.0;
//         if (completedBookingsCount >= 3) {
//           discountPercent = 10.0;
//         }
//         final discountAmount = rawBasePay * (discountPercent / 100.0);
//         final basePay = rawBasePay - discountAmount;

//         double fee = 0.0;
//         if (paymentMethod == 'Card') {
//           fee = (basePay * 0.05) + clientDeferredFee;
//         }

//         setModalState(() {
//           workingHours = hours;
//           totalPaymentAmount = basePay + fee;
//         });
//       } else {
//         setModalState(() {
//           workingHours = 0.0;
//           totalPaymentAmount = 0.0;
//         });
//       }
//     }
//   }

//   bool _isPastTime(Time selectedTime, String dateString) {
//     final now = DateTime.now();
//     final todayStr = DateFormat('dd MMM yyyy').format(now);
//     if (dateString == todayStr) {
//       final selectedDateTime = DateTime(
//         now.year,
//         now.month,
//         now.day,
//         selectedTime.hour,
//         selectedTime.minute,
//       );
//       return selectedDateTime.isBefore(now);
//     }
//     return false;
//   }

//   void _showBookingRegisteredDialog({
//     required BuildContext context,
//     required String paymentMethod,
//     required double amount,
//   }) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (dialogContext) {
//         return Dialog(
//           backgroundColor: Colors.transparent,
//           child: Container(
//             padding: const EdgeInsets.all(24),
//             decoration: BoxDecoration(
//               color: AppColors.beige,
//               borderRadius: BorderRadius.circular(20),
//               border: Border.all(color: AppColors.primaryColor, width: 2),
//               boxShadow: const [
//                 BoxShadow(
//                   color: Colors.black26,
//                   blurRadius: 10,
//                   offset: Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: Colors.green.shade50,
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                       color: Colors.green,
//                       width: 2,
//                     ),
//                   ),
//                   child: const Icon(
//                     Icons.check_circle_rounded,
//                     color: Colors.green,
//                     size: 50,
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 CustomText(
//                   "Booking Registered!",
//                   color: AppColors.primaryColor,
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 15),
//                 CustomText(
//                   paymentMethod == 'Cash'
//                       ? "Your booking for Rs. ${amount.toStringAsFixed(2)} has been successfully registered. Please pay in cash after the service is completed."
//                       : "Your booking for Rs. ${amount.toStringAsFixed(2)} has been registered. Card payment will be required after the worker completes the task.",
//                   color: AppColors.primaryColor.withOpacity(0.8),
//                   fontSize: 14,
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 24),
//                 CustomButton(
//                   containerColor: AppColors.primaryColor,
//                   color: AppColors.beige,
//                   text: "Great!",
//                   onTap: () {
//                     Navigator.pop(dialogContext); // Close dialog
//                     Navigator.pop(context); // Close booking sheet
//                     clearBookingFields();
//                   },
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   void _confirmBooking({
//     required String paymentMethod,
//     required String address,
//     required double basePayment,
//     required double clientFee,
//     required double providerFee,
//     required double clientDeferredFee,
//     required double providerDeferredFee,
//     required int clientCashCount,
//     required double hourlyRate,
//   }) async {
//     final customerName = nameController.text.trim();
//     final customerPhone = phoneController.text.trim();

//     final workerId = widget.provider['id'] ?? widget.provider['user_id'] ?? 2;
//     final serviceName = widget.provider['service_name'] ?? 'Gardener';

//     final bookingData = {
//       'user_id': SessionManager.userId,
//       'worker_id': workerId,
//       'service_name': serviceName,
//       'customer_name': customerName,
//       'customer_phone': customerPhone,
//       'booking_date': selectedDate,
//       'booking_time': "$selectedTime - $selectedEndTime (${workingHours.toStringAsFixed(1)} hrs)",
//       'total_payment': "Rs. ${totalPaymentAmount.toStringAsFixed(2)} ($paymentMethod)",
//       'status': 'PENDING',
//       'address': address,
//       'base_payment': basePayment,
//       'client_fee': clientFee,
//       'provider_fee': providerFee,
//       'hourly_rate': hourlyRate,
//     };

//     // Store in SQLite
//     await DatabaseHelper.instance.createBooking(bookingData);

//     // Update deferred balances and counts!
//     if (paymentMethod == 'Cash') {
//       final deferredCharge = basePayment * 0.05;
//       final newClientDeferred = clientDeferredFee + deferredCharge;
//       final newProviderDeferred = providerDeferredFee + deferredCharge;
//       final newCashCount = clientCashCount + 1;

//       await DatabaseHelper.instance.updateDeferredFeeAndCashCount(
//         userId: SessionManager.userId,
//         deferredFee: newClientDeferred,
//         continuousCashCount: newCashCount,
//       );
//       await DatabaseHelper.instance.updateDeferredFeeAndCashCount(
//         userId: workerId,
//         deferredFee: newProviderDeferred,
//         continuousCashCount: 0,
//       );
//     } else {
//       await DatabaseHelper.instance.updateDeferredFeeAndCashCount(
//         userId: SessionManager.userId,
//         deferredFee: 0.0,
//         continuousCashCount: 0,
//       );
//       await DatabaseHelper.instance.updateDeferredFeeAndCashCount(
//         userId: workerId,
//         deferredFee: 0.0,
//         continuousCashCount: 0,
//       );
//     }

//     if (!mounted) return;

//     // Show Success Dialog
//     _showBookingRegisteredDialog(
//       context: context,
//       paymentMethod: paymentMethod,
//       amount: totalPaymentAmount,
//     );
//   }

//   void _showAddAddressDialog(
//     BuildContext sheetContext,
//     StateSetter setModalState,
//     List<Map<String, dynamic>> userAddresses,
//     Function(List<Map<String, dynamic>> updatedAddresses, Map<String, dynamic> newAddress) onAddressAdded,
//   ) {
//     final TextEditingController addressTitleController = TextEditingController();
//     final TextEditingController addressContentController = TextEditingController();

//     showModalBottomSheet(
//       context: sheetContext,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (context) {
//         return Container(
//           padding: EdgeInsets.only(
//             left: 20,
//             right: 20,
//             top: 20,
//             bottom: MediaQuery.of(context).viewInsets.bottom + 20,
//           ),
//           decoration: BoxDecoration(
//             color: AppColors.beige,
//             borderRadius: const BorderRadius.only(
//               topLeft: Radius.circular(20),
//               topRight: Radius.circular(20),
//             ),
//           ),
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CustomText(
//                   "Add Address",
//                   color: AppColors.primaryColor,
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 const SizedBox(height: 15),
//                 TextField(
//                   controller: addressTitleController,
//                   style: const TextStyle(color: AppColors.primaryColor),
//                   decoration: const InputDecoration(
//                     labelText: "Address Title (e.g. Home, Work)",
//                     labelStyle: TextStyle(color: AppColors.ash),
//                     focusedBorder: UnderlineInputBorder(
//                       borderSide: BorderSide(color: AppColors.primaryColor),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 TextField(
//                   controller: addressContentController,
//                   style: const TextStyle(color: AppColors.primaryColor),
//                   decoration: const InputDecoration(
//                     labelText: "Full Address",
//                     labelStyle: TextStyle(color: AppColors.ash),
//                     focusedBorder: UnderlineInputBorder(
//                       borderSide: BorderSide(color: AppColors.primaryColor),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 Center(
//                   child: CustomButton(
//                     containerColor: AppColors.primaryColor,
//                     color: AppColors.beige,
//                     text: "Save Address",
//                     onTap: () async {
//                       final title = addressTitleController.text.trim();
//                       final addressStr = addressContentController.text.trim();

//                       if (title.isEmpty || addressStr.isEmpty) {
//                         SnackBarr.showSnackBar(context, "Please enter all fields.", type: AnimatedSnackBarType.warning);
//                         return;
//                       }

//                       final newAddrMap = {
//                         'user_id': SessionManager.userId,
//                         'title': title,
//                         'address': addressStr,
//                       };

//                       final newId = await DatabaseHelper.instance.addAddress(newAddrMap);
//                       final completeAddr = {
//                         'id': newId,
//                         'user_id': SessionManager.userId,
//                         'title': title,
//                         'address': addressStr,
//                       };

//                       final list = await DatabaseHelper.instance.getAddressesForUser(SessionManager.userId);
//                       onAddressAdded(list, completeAddr);
//                       if (context.mounted) {
//                         Navigator.pop(context);
//                         SnackBarr.showSnackBar(context, "Address added successfully!", type: AnimatedSnackBarType.success);
//                       }
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final name = widget.provider['name'] ?? 'John Silva';
//     final serviceName = widget.provider['service_name'] ?? 'Gardener';
//     final hourlyRate = widget.provider['hourly_rate'] ?? '1000 LKR/hr';
//     final bio = widget.provider['bio'] ?? 'I provide high-quality services including routine maintenance, specialized projects, and custom repairs.';

//     return Scaffold(
//       backgroundColor: AppColors.primaryColor,
//       body: SafeArea(
//         bottom: false,
//         child: Stack(
//           children: [
//             SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   SizedBox(
//                     height: 300,
//                     width: double.infinity,
//                     child: (() {
//                       final path = widget.provider['profile_picture'];
//                       if (path != null && path != 'default' && path.toString().isNotEmpty) {
//                         final file = File(path.toString());
//                         if (file.existsSync()) {
//                           return Image.file(
//                             file,
//                             fit: BoxFit.cover,
//                           );
//                         }
//                       }
//                       return Image.asset(
//                         "assets/icons/profile.png",
//                         fit: BoxFit.cover,
//                       );
//                     })(),
//                   ),

//                   Container(
//                     padding: const EdgeInsets.only(
//                       left: 15,
//                       right: 15,
//                       top: 25,
//                       bottom: 120,
//                     ),
//                     width: double.infinity,
//                     decoration: BoxDecoration(
//                       color: AppColors.beige,
//                       borderRadius: const BorderRadius.vertical(
//                         top: Radius.circular(40),
//                       ),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           mainAxisAlignment:
//                               MainAxisAlignment.spaceBetween,
//                           crossAxisAlignment:
//                               CrossAxisAlignment.start,
//                           children: [
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment:
//                                     CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     children: [
//                                       CustomText(
//                                         name,
//                                         color: AppColors.primaryColor,
//                                         fontSize: 20,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                       if (widget.provider['is_verified'] == 1) ...[
//                                         const SizedBox(width: 6),
//                                         const Icon(
//                                           Icons.verified_rounded,
//                                           color: Colors.green,
//                                           size: 18,
//                                         ),
//                                       ],
//                                     ],
//                                   ),

//                                   CustomText(
//                                     "$serviceName Specialist",
//                                     color: AppColors.ash,
//                                     fontSize: 15,
//                                     fontWeight: FontWeight.bold,
//                                   ),
                                  
//                                   // Display gender tag if present
//                                   (() {
//                                     final gender = widget.provider['gender'] ?? '';
//                                     if (gender.toString().isEmpty) {
//                                       return const SizedBox.shrink();
//                                     }
//                                     return Padding(
//                                       padding: const EdgeInsets.only(top: 4),
//                                       child: CustomText(
//                                         "Gender: $gender",
//                                         color: AppColors.ash,
//                                         fontSize: 13,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                     );
//                                   })(),
//                                 ],
//                               ),
//                             ),

//                             CustomText(
//                               "Rs. $hourlyRate",
//                               color: AppColors.primaryColor,
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ],
//                         ),

//                         const SizedBox(height: 25),

//                         CustomText(
//                           "Service Description",
//                           color: AppColors.primaryColor,
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),

//                         const SizedBox(height: 5),

//                         CustomText(
//                           bio,
//                           color: AppColors.ash,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),

//                         const SizedBox(height: 25),

//                         CustomText(
//                           "Ratings & Reviews",
//                           color: AppColors.primaryColor,
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),

//                         const SizedBox(height: 10),

//                         Container(
//                           padding: const EdgeInsets.all(15),
//                           decoration: BoxDecoration(
//                             color:
//                                 AppColors.primaryColor.withOpacity(
//                               0.2,
//                             ),
//                             borderRadius:
//                                 BorderRadius.circular(15),
//                           ),
//                           child: Row(
//                             crossAxisAlignment:
//                                 CrossAxisAlignment.center,
//                             children: [
//                               CustomText(
//                                 _avgRating.toStringAsFixed(1),
//                                 color: AppColors.primaryColor,
//                                 fontSize: 40,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               const SizedBox(width: 15),
//                               Column(
//                                 crossAxisAlignment:
//                                     CrossAxisAlignment.start,
//                                 children: [
//                                   CommonRatingBar(
//                                     initialRating: _avgRating,
//                                     itemSize: 18,
//                                     onRatingUpdate: (_) {},
//                                   ),
//                                   const SizedBox(height: 5),
//                                   CustomText(
//                                     "$_reviewCount Reviews",
//                                     color: AppColors.ash,
//                                     fontSize: 13,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),

//                         const SizedBox(height: 15),

//                         _loadingReviews
//                             ? const Center(child: CircularProgressIndicator())
//                             : _providerReviews.isEmpty
//                                 ? Center(
//                                     child: Padding(
//                                       padding: const EdgeInsets.symmetric(vertical: 20),
//                                       child: CustomText(
//                                         "No customer reviews yet.",
//                                         color: AppColors.ash,
//                                         fontSize: 14,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                   )
//                                 : ListView.builder(
//                                     shrinkWrap: true,
//                                     physics: const NeverScrollableScrollPhysics(),
//                                     itemCount: _providerReviews.length,
//                                     itemBuilder: (context, index) {
//                                       return CustomerReviewCard(review: _providerReviews[index]);
//                                     },
//                                   ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             Positioned(
//               top: 30,
//               left: 20,
//               child: CircleAvatar(
//                 radius: 20,
//                 backgroundColor: Colors.white,
//                 child: CommonBackButton(
//                   color: AppColors.primaryColor,
//                   size: 18,
//                 ),
//               ),
//             ),

//             Positioned(
//               bottom: 0,
//               left: 0,
//               right: 0,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 20,
//                   vertical: 15,
//                 ),
//                 color: AppColors.beige,
//                 child: SafeArea(
//                   top: false,
//                   child: CustomButton(
//                     text: "Book Service Now",
//                     containerColor: AppColors.primaryColor,
//                     color: AppColors.beige,
//                     onTap: () {
//                       _resetInputFields();
//                       List<Map<String, dynamic>> userAddresses = [];
//                       Map<String, dynamic>? selectedAddress;
//                       bool firstLoad = true;
//                       String selectedPaymentMethod = 'Card';
//                       double clientDeferredFee = 0.0;
//                       double providerDeferredFee = 0.0;
//                       int clientCashCount = 0;

//                       showModalBottomSheet(
//                         context: context,
//                         isScrollControlled: true,
//                         builder: (context) {
//                           return StatefulBuilder(
//                             builder: (context, setModalState) {
//                               if (firstLoad) {
//                                 firstLoad = false;
//                                 Future.wait([
//                                   DatabaseHelper.instance.getAddressesForUser(SessionManager.userId),
//                                   DatabaseHelper.instance.getUserById(SessionManager.userId),
//                                   DatabaseHelper.instance.getUserById(widget.provider['id'] ?? widget.provider['user_id'] ?? 2),
//                                 ]).then((results) {
//                                   final addrList = results[0] as List<Map<String, dynamic>>;
//                                   final clientUser = results[1] as Map<String, dynamic>?;
//                                   final providerUser = results[2] as Map<String, dynamic>?;

//                                   setModalState(() {
//                                     userAddresses = List<Map<String, dynamic>>.from(addrList);
//                                     if (addrList.isNotEmpty) {
//                                       selectedAddress = addrList.first;
//                                     }
//                                     if (clientUser != null) {
//                                       clientDeferredFee = (clientUser['deferred_fee'] as num?)?.toDouble() ?? 0.0;
//                                       clientCashCount = (clientUser['continuous_cash_count'] as num?)?.toInt() ?? 0;
//                                       if (clientCashCount >= 2) {
//                                         selectedPaymentMethod = 'Card';
//                                       }
//                                     }
//                                     if (providerUser != null) {
//                                       providerDeferredFee = (providerUser['deferred_fee'] as num?)?.toDouble() ?? 0.0;
//                                     }
//                                     _calculateHoursAndPayment(setModalState, selectedPaymentMethod, clientDeferredFee);
//                                   });
//                                 });
//                               }

//                               return Padding(
//                                 padding: EdgeInsets.only(
//                                   bottom: MediaQuery.of(context).viewInsets.bottom,
//                                 ),
//                                 child: Container(
//                                   padding: const EdgeInsets.fromLTRB(15, 55, 15, 40),
//                                   decoration: BoxDecoration(
//                                     color: AppColors.beige,
//                                     borderRadius: BorderRadius.circular(40),
//                                   ),
//                                   child: SingleChildScrollView(
//                                     child: Column(
//                                       mainAxisSize: MainAxisSize.min,
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         CustomText(
//                                           "Complete your Booking",
//                                           color: AppColors.primaryColor,
//                                           fontSize: 20,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                         const SizedBox(height: 20),
//                                         NameNumberTextField(
//                                           icon: Icons.person,
//                                           hintText: "Your Name",
//                                           controller: nameController,
//                                         ),
//                                         NameNumberTextField(
//                                           icon: Icons.phone,
//                                           hintText: "Phone Number",
//                                           controller: phoneController,
//                                           keyboardType: TextInputType.phone,
//                                           maxLength: 10,
//                                           inputFormatters: [FilteringTextInputFormatter.digitsOnly],
//                                         ),
                                        
//                                          // Calendar date
//                                          InkWell(
//                                            onTap: () async {
//                                              final dates = await Calendar.showCalendar(context);
//                                              if (dates != null && dates.isNotEmpty && dates[0] != null) {
//                                                final pickedStr = DateFormat('dd MMM yyyy').format(dates[0]!);
//                                                final now = DateTime.now();
//                                                final todayStr = DateFormat('dd MMM yyyy').format(now);
                                               
//                                                if (pickedStr == todayStr) {
//                                                  if (!mounted) return;
//                                                  // Reset start time if it is in the past for today
//                                                  if (selectedTime != "Select Start Time" && _isPastTime(time, pickedStr)) {
//                                                    setModalState(() {
//                                                      selectedTime = "Select Start Time";
//                                                      time = Time(hour: now.hour + 1, minute: 0);
//                                                    });
//                                                    SnackBarr.showSnackBar(context, "Reset start time as it has already passed today.", type: AnimatedSnackBarType.warning);
//                                                  }
//                                                  // Reset end time if it is in the past for today
//                                                  if (selectedEndTime != "Select End Time" && _isPastTime(endTime, pickedStr)) {
//                                                    setModalState(() {
//                                                      selectedEndTime = "Select End Time";
//                                                      endTime = Time(hour: now.hour + 2, minute: 0);
//                                                    });
//                                                    SnackBarr.showSnackBar(context, "Reset end time as it has already passed today.", type: AnimatedSnackBarType.warning);
//                                                  }
//                                                  _calculateHoursAndPayment(setModalState, selectedPaymentMethod, clientDeferredFee);
//                                                }
                                               
//                                                setModalState(() {
//                                                  selectedDate = pickedStr;
//                                                });
//                                                _checkAvailabilityConflict(setModalState);
//                                              }
//                                            },
//                                            child: TimeDateTile(
//                                              icon: Icons.calendar_today_rounded,
//                                              text: selectedDate,
//                                            ),
//                                          ),

//                                          // Start Time
//                                          InkWell(
//                                            onTap: () {
//                                              TimePickerHelper.showTimePickerDialog(
//                                                context,
//                                                time: time,
//                                                onChange: (selected) {
//                                                  if (_isPastTime(selected, selectedDate)) {
//                                                    SnackBarr.showSnackBar(context, "Selected start time has already passed today.", type: AnimatedSnackBarType.warning);
//                                                    return;
//                                                  }
//                                                  setModalState(() {
//                                                    time = selected;
//                                                    selectedTime = "${selected.hourOfPeriod.toString().padLeft(2, '0')}:${selected.minute.toString().padLeft(2, '0')} ${selected.period == DayPeriod.am ? "AM" : "PM"}";
//                                                  });
//                                                  _calculateHoursAndPayment(setModalState, selectedPaymentMethod, clientDeferredFee);
//                                                  _checkAvailabilityConflict(setModalState);
//                                                },
//                                              );
//                                            },
//                                            child: TimeDateTile(
//                                              icon: Icons.access_time_rounded,
//                                              text: "Start: $selectedTime",
//                                            ),
//                                          ),

//                                          // End Time
//                                          InkWell(
//                                            onTap: () {
//                                              TimePickerHelper.showTimePickerDialog(
//                                                context,
//                                                time: endTime,
//                                                onChange: (selected) {
//                                                  if (_isPastTime(selected, selectedDate)) {
//                                                    SnackBarr.showSnackBar(context, "Selected end time has already passed today.", type: AnimatedSnackBarType.warning);
//                                                    return;
//                                                  }
//                                                  setModalState(() {
//                                                    endTime = selected;
//                                                    selectedEndTime = "${selected.hourOfPeriod.toString().padLeft(2, '0')}:${selected.minute.toString().padLeft(2, '0')} ${selected.period == DayPeriod.am ? "AM" : "PM"}";
//                                                  });
//                                                  _calculateHoursAndPayment(setModalState, selectedPaymentMethod, clientDeferredFee);
//                                                  _checkAvailabilityConflict(setModalState);
//                                                },
//                                              );
//                                            },
//                                            child: TimeDateTile(
//                                              icon: Icons.access_time_rounded,
//                                              text: "End: $selectedEndTime",
//                                            ),
//                                          ),

//                                          if (_conflictError != null) ...[
//                                            const SizedBox(height: 10),
//                                            Container(
//                                              padding: const EdgeInsets.all(12),
//                                              margin: const EdgeInsets.symmetric(horizontal: 10),
//                                              decoration: BoxDecoration(
//                                                color: Colors.red.shade50,
//                                                border: Border.all(color: Colors.red.shade200),
//                                                borderRadius: BorderRadius.circular(8),
//                                              ),
//                                              child: Row(
//                                                children: [
//                                                  const Icon(Icons.error_outline_rounded, color: Colors.red),
//                                                  const SizedBox(width: 10),
//                                                  Expanded(
//                                                    child: CustomText(
//                                                      _conflictError!,
//                                                      color: Colors.red.shade900,
//                                                      fontSize: 13,
//                                                      fontWeight: FontWeight.bold,
//                                                    ),
//                                                  ),
//                                                ],
//                                              ),
//                                            ),
//                                          ],

//                                          // Address selection block
//                                          const SizedBox(height: 20),
//                                          CustomText(
//                                            "Select Service Address",
//                                            color: AppColors.primaryColor,
//                                            fontSize: 16,
//                                            fontWeight: FontWeight.bold,
//                                          ),
//                                          const SizedBox(height: 10),
//                                          if (userAddresses.isEmpty) ...[
//                                            Center(
//                                              child: Column(
//                                                children: [
//                                                  CustomText(
//                                                    "No saved addresses.",
//                                                    color: AppColors.ash,
//                                                    fontSize: 13,
//                                                  ),
//                                                  const SizedBox(height: 5),
//                                                  TextButton.icon(
//                                                    onPressed: () => _showAddAddressDialog(context, setModalState, userAddresses, (updatedAddresses, newAddress) {
//                                                      setModalState(() {
//                                                        userAddresses.clear();
//                                                        userAddresses.addAll(updatedAddresses);
//                                                        selectedAddress = newAddress;
//                                                      });
//                                                    }),
//                                                    icon: Icon(Icons.add, color: AppColors.primaryColor),
//                                                    label: CustomText("Add New Address", color: AppColors.primaryColor, fontWeight: FontWeight.bold),
//                                                  ),
//                                                ],
//                                              ),
//                                            ),
//                                          ] else ...[
//                                            SizedBox(
//                                              height: 50,
//                                              child: ListView.builder(
//                                                scrollDirection: Axis.horizontal,
//                                                itemCount: userAddresses.length,
//                                                itemBuilder: (context, idx) {
//                                                   final addr = userAddresses[idx];
//                                                   final isSelected = selectedAddress?['id'] == addr['id'];
//                                                   final displayStr = "${addr['title']}: ${addr['address']}";

//                                                   return GestureDetector(
//                                                     onTap: () {
//                                                       setModalState(() {
//                                                         selectedAddress = addr;
//                                                       });
//                                                     },
//                                                     child: Container(
//                                                       margin: const EdgeInsets.only(right: 8),
//                                                       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                                                       decoration: BoxDecoration(
//                                                         color: isSelected ? AppColors.primaryColor : Colors.white,
//                                                         borderRadius: BorderRadius.circular(10),
//                                                         border: Border.all(color: AppColors.primaryColor),
//                                                       ),
//                                                       child: Center(
//                                                         child: CustomText(
//                                                           displayStr,
//                                                           color: isSelected ? Colors.white : AppColors.primaryColor,
//                                                           fontWeight: FontWeight.bold,
//                                                           fontSize: 13,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   );
//                                                },
//                                              ),
//                                            ),
//                                            const SizedBox(height: 10),
//                                            Center(
//                                              child: TextButton.icon(
//                                                onPressed: () => _showAddAddressDialog(context, setModalState, userAddresses, (updatedAddresses, newAddress) {
//                                                  setModalState(() {
//                                                    userAddresses.clear();
//                                                    userAddresses.addAll(updatedAddresses);
//                                                    selectedAddress = newAddress;
//                                                  });
//                                                }),
//                                                icon: Icon(Icons.add, color: AppColors.primaryColor, size: 18),
//                                                label: CustomText("Add Different Address", color: AppColors.primaryColor, fontWeight: FontWeight.bold, fontSize: 13),
//                                              ),
//                                            ),
//                                          ],

//                                          const SizedBox(height: 15),

//                                          Row(
//                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                            children: [
//                                              CustomText(
//                                                "Working Hours",
//                                                color: AppColors.primaryColor,
//                                                fontSize: 15,
//                                                fontWeight: FontWeight.bold,
//                                              ),
//                                              CustomText(
//                                                "${workingHours.toStringAsFixed(1)} hrs",
//                                                color: AppColors.primaryColor,
//                                                fontSize: 15,
//                                                fontWeight: FontWeight.bold,
//                                              ),
//                                            ],
//                                          ),

//                                          // Display Loyalty Discount row if unlocked (>= 3 bookings)
//                                          if (completedBookingsCount >= 3)
//                                            Row(
//                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                              children: [
//                                                const CustomText(
//                                                  "Loyalty Discount (10%)",
//                                                  color: Colors.green,
//                                                  fontSize: 15,
//                                                  fontWeight: FontWeight.bold,
//                                                ),
//                                                CustomText(
//                                                  "- Rs. ${(workingHours * parseHourlyRate(widget.provider['hourly_rate'] ?? '1000') * 0.10).toStringAsFixed(2)}",
//                                                  color: Colors.green,
//                                                  fontSize: 15,
//                                                  fontWeight: FontWeight.bold,
//                                                ),
//                                              ],
//                                            ),

//                                          Row(
//                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                            children: [
//                                              CustomText(
//                                                selectedPaymentMethod == 'Card' && clientDeferredFee > 0
//                                                    ? "Platform Fee (5% + Deferred)"
//                                                    : "Platform Fee (5%)",
//                                                color: AppColors.primaryColor,
//                                                fontSize: 15,
//                                                fontWeight: FontWeight.bold,
//                                              ),
//                                              CustomText(
//                                                "Rs. ${(selectedPaymentMethod == 'Card' ? ((workingHours * parseHourlyRate(widget.provider['hourly_rate'] ?? '1000') * (completedBookingsCount >= 3 ? 0.90 : 1.0)) * 0.05 + clientDeferredFee) : 0.0).toStringAsFixed(2)}",
//                                                color: AppColors.primaryColor,
//                                                fontSize: 15,
//                                                fontWeight: FontWeight.bold,
//                                              ),
//                                            ],
//                                          ),

//                                          Row(
//                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                            children: [
//                                              CustomText(
//                                                "Total Payment",
//                                                color: AppColors.primaryColor,
//                                                fontSize: 15,
//                                                fontWeight: FontWeight.bold,
//                                              ),
//                                              CustomText(
//                                                "Rs. ${totalPaymentAmount.toStringAsFixed(2)}",
//                                                color: AppColors.primaryColor,
//                                                fontSize: 16,
//                                                fontWeight: FontWeight.bold,
//                                              ),
//                                            ],
//                                          ),
//                                         const SizedBox(height: 20),

//                                         CustomText(
//                                           "Select Payment Method",
//                                           color: AppColors.primaryColor,
//                                           fontSize: 16,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                         const SizedBox(height: 10),
//                                         Row(
//                                           children: [
//                                             Expanded(
//                                               child: GestureDetector(
//                                                 onTap: () {
//                                                   setModalState(() {
//                                                     selectedPaymentMethod = 'Card';
//                                                     _calculateHoursAndPayment(setModalState, 'Card', clientDeferredFee);
//                                                   });
//                                                 },
//                                                 child: Container(
//                                                   padding: const EdgeInsets.symmetric(vertical: 12),
//                                                   decoration: BoxDecoration(
//                                                     color: selectedPaymentMethod == 'Card' ? AppColors.primaryColor : Colors.white,
//                                                     borderRadius: BorderRadius.circular(10),
//                                                     border: Border.all(color: AppColors.primaryColor),
//                                                   ),
//                                                   child: Row(
//                                                     mainAxisAlignment: MainAxisAlignment.center,
//                                                     children: [
//                                                       Icon(
//                                                         Icons.credit_card_rounded,
//                                                         color: selectedPaymentMethod == 'Card' ? Colors.white : AppColors.primaryColor,
//                                                         size: 18,
//                                                       ),
//                                                       const SizedBox(width: 8),
//                                                       CustomText(
//                                                         "Card",
//                                                         color: selectedPaymentMethod == 'Card' ? Colors.white : AppColors.primaryColor,
//                                                         fontWeight: FontWeight.bold,
//                                                         fontSize: 14,
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                             const SizedBox(width: 12),
//                                             Expanded(
//                                               child: GestureDetector(
//                                                 onTap: clientCashCount >= 2
//                                                     ? null
//                                                     : () {
//                                                         setModalState(() {
//                                                           selectedPaymentMethod = 'Cash';
//                                                           _calculateHoursAndPayment(setModalState, 'Cash', clientDeferredFee);
//                                                         });
//                                                       },
//                                                 child: Container(
//                                                   padding: const EdgeInsets.symmetric(vertical: 12),
//                                                   decoration: BoxDecoration(
//                                                     color: clientCashCount >= 2
//                                                         ? Colors.grey.shade100
//                                                         : (selectedPaymentMethod == 'Cash' ? AppColors.primaryColor : Colors.white),
//                                                     borderRadius: BorderRadius.circular(10),
//                                                     border: Border.all(color: clientCashCount >= 2 ? Colors.grey.shade300 : AppColors.primaryColor),
//                                                   ),
//                                                   child: Row(
//                                                     mainAxisAlignment: MainAxisAlignment.center,
//                                                     children: [
//                                                       Icon(
//                                                         Icons.payments_rounded,
//                                                         color: clientCashCount >= 2
//                                                             ? Colors.grey
//                                                             : (selectedPaymentMethod == 'Cash' ? Colors.white : AppColors.primaryColor),
//                                                         size: 18,
//                                                       ),
//                                                       const SizedBox(width: 8),
//                                                       CustomText(
//                                                         "Cash",
//                                                         color: clientCashCount >= 2
//                                                             ? Colors.grey
//                                                             : (selectedPaymentMethod == 'Cash' ? Colors.white : AppColors.primaryColor),
//                                                         fontWeight: FontWeight.bold,
//                                                         fontSize: 14,
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                         ),
                                        
//                                         if (clientCashCount >= 2) ...[
//                                           const SizedBox(height: 8),
//                                           CustomText(
//                                             "Cash disabled: Max 2 consecutive cash bookings reached. Use Card to reset.",
//                                             color: Colors.red.shade900,
//                                             fontSize: 11,
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ],
//                                         const SizedBox(height: 20),

//                                         if (selectedPaymentMethod == 'Card') ...[
//                                           Container(
//                                             width: double.infinity,
//                                             padding: const EdgeInsets.all(15),
//                                             decoration: BoxDecoration(
//                                               color: AppColors.primaryColor.withOpacity(0.08),
//                                               borderRadius: BorderRadius.circular(12),
//                                               border: Border.all(color: AppColors.primaryColor.withOpacity(0.2)),
//                                             ),
//                                             child: Row(
//                                               children: [
//                                                 Icon(Icons.info_outline_rounded, color: AppColors.primaryColor, size: 20),
//                                                 const SizedBox(width: 12),
//                                                 Expanded(
//                                                   child: CustomText(
//                                                     "Card payment: You will be prompted to enter your payment card details after the worker has completed the job.",
//                                                     color: AppColors.primaryColor,
//                                                     fontSize: 13,
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ] else ...[
//                                           Container(
//                                             width: double.infinity,
//                                             padding: const EdgeInsets.all(15),
//                                             decoration: BoxDecoration(
//                                               color: AppColors.primaryColor.withOpacity(0.08),
//                                               borderRadius: BorderRadius.circular(12),
//                                               border: Border.all(color: AppColors.primaryColor.withOpacity(0.2)),
//                                             ),
//                                             child: Row(
//                                               children: [
//                                                 Icon(Icons.info_outline_rounded, color: AppColors.primaryColor, size: 20),
//                                                 const SizedBox(width: 12),
//                                                 Expanded(
//                                                   child: CustomText(
//                                                     "Cash payment: You will pay the provider directly in cash upon job completion.",
//                                                     color: AppColors.primaryColor,
//                                                     fontSize: 13,
//                                                     fontWeight: FontWeight.w500,
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ],

//                                         const SizedBox(height: 25),

//                                         Align(
//                                           alignment: Alignment.bottomCenter,
//                                           child: CustomButton(
//                                             text: "Confirm Booking",
//                                             containerColor: AppColors.primaryColor,
//                                             color: AppColors.beige,
//                                             onTap: () {
//                                               if (nameController.text.trim().isEmpty || 
//                                                   phoneController.text.trim().isEmpty || 
//                                                   selectedDate == "Select Date" || 
//                                                   selectedTime == "Select Start Time" || 
//                                                   selectedEndTime == "Select End Time") {
//                                                 SnackBarr.showSnackBar(context, "Please complete name, phone, date, start and end times first.", type: AnimatedSnackBarType.warning);
//                                                 return;
//                                               }
                                              
//                                               final phoneStr = phoneController.text.trim();
//                                               if (phoneStr.length != 10 || !RegExp(r'^\d{10}$').hasMatch(phoneStr)) {
//                                                 SnackBarr.showSnackBar(context, "Phone number must be exactly 10 digits.", type: AnimatedSnackBarType.warning);
//                                                 return;
//                                               }
//                                               if (_conflictError != null) {
//                                                 SnackBarr.showSnackBar(context, _conflictError!, type: AnimatedSnackBarType.warning);
//                                                 return;
//                                               }
//                                               if (workingHours <= 0) {
//                                                 SnackBarr.showSnackBar(context, "End time must be after start time.", type: AnimatedSnackBarType.warning);
//                                                 return;
//                                               }

//                                               // Past Time validation for current day bookings
//                                               final now = DateTime.now();
//                                               final todayStr = DateFormat('dd MMM yyyy').format(now);
//                                               if (selectedDate == todayStr) {
//                                                 try {
//                                                   final timeParts = selectedTime.split(' ');
//                                                   final timeStr = timeParts[0]; // e.g. "10:30"
//                                                   final amPm = timeParts[1]; // e.g. "AM"
                                                  
//                                                   final hourMin = timeStr.split(':');
//                                                   int hour = int.parse(hourMin[0]);
//                                                   int minute = int.parse(hourMin[1]);
                                                  
//                                                   if (amPm == 'PM' && hour < 12) {
//                                                     hour += 12;
//                                                   } else if (amPm == 'AM' && hour == 12) {
//                                                     hour = 0;
//                                                   }
                                                  
//                                                   final selectedDateTime = DateTime(now.year, now.month, now.day, hour, minute);
//                                                   if (selectedDateTime.isBefore(now)) {
//                                                     SnackBarr.showSnackBar(context, "Selected start time has already passed today.", type: AnimatedSnackBarType.warning);
//                                                     return;
//                                                   }
//                                                 } catch (e) {
//                                                   // Fallback
//                                                 }
//                                               }

//                                               if (selectedAddress == null) {
//                                                 SnackBarr.showSnackBar(context, "Please add and select a service address.", type: AnimatedSnackBarType.warning);
//                                                 return;
//                                               }
                                              
//                                               final rate = parseHourlyRate(widget.provider['hourly_rate'] ?? '1000');
//                                               final rawBasePayment = workingHours * rate;
                                              
//                                               // Deduct loyalty discount from final payment details:
//                                               double discountPercent = 0.0;
//                                               if (completedBookingsCount >= 3) {
//                                                 discountPercent = 10.0;
//                                               }
//                                               final discountAmount = rawBasePayment * (discountPercent / 100.0);
//                                               final basePayment = rawBasePayment - discountAmount;
                                              
//                                               double clientFee = 0.0;
//                                               double providerFee = 0.0;
//                                               if (selectedPaymentMethod == 'Card') {
//                                                 clientFee = (basePayment * 0.05) + clientDeferredFee;
//                                                 providerFee = (basePayment * 0.05) + providerDeferredFee;
//                                               }

//                                               _confirmBooking(
//                                                 paymentMethod: selectedPaymentMethod,
//                                                 address: selectedAddress!['address'],
//                                                 basePayment: basePayment,
//                                                 clientFee: clientFee,
//                                                 providerFee: providerFee,
//                                                 clientDeferredFee: clientDeferredFee,
//                                                 providerDeferredFee: providerDeferredFee,
//                                                 clientCashCount: clientCashCount,
//                                                 hourlyRate: rate,
//                                               );
//                                             },
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               );
//                             },
//                           );
//                         },
//                       );
//                     },
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   double parseHourlyRate(String rateText) {
//     final cleanText = rateText.replaceAll('Rs.', '').replaceAll('Rs', '').replaceAll('LKR', '').replaceAll('/hr', '').trim();
//     final numericOnly = cleanText.replaceAll(RegExp(r'[^0-9.]'), '');
//     return double.tryParse(numericOnly) ?? 1000.0;
//   }
// }
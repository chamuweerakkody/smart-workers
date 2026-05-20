import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:day_night_time_picker/day_night_time_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:logger/logger.dart';

import 'package:smart_workers/components/common_back_button.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';

import 'package:smart_workers/helpers/calendar.dart';
import 'package:smart_workers/helpers/navigate.dart';
import 'package:smart_workers/helpers/rating_bar.dart';
import 'package:smart_workers/helpers/snack_bar.dart';
import 'package:smart_workers/helpers/time_selector.dart';

import 'package:smart_workers/screens/user_screens/about_services/widgets/customer_review_card.dart';
import 'package:smart_workers/screens/user_screens/about_services/widgets/name_number_textfield.dart';
import 'package:smart_workers/screens/user_screens/about_services/widgets/rating_bar.dart';
import 'package:smart_workers/screens/user_screens/about_services/widgets/time_date_tile.dart';

import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/payment_methods_screen.dart';

import 'package:smart_workers/utils/constants/app_colors.dart';

class ProviderDetails extends StatefulWidget {
  const ProviderDetails({super.key});

  @override
  State<ProviderDetails> createState() => _ProviderDetailsState();
}

class _ProviderDetailsState extends State<ProviderDetails> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  Map<String, String>? selectedCard;

  String selectedDate = "Select Date";
  String selectedTime = "Select Time";

  Time time = Time(hour: 10, minute: 00);

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void clearBookingFields() {
    nameController.clear();
    phoneController.clear();

    setState(() {
      selectedDate = "Select Date";
      selectedTime = "Select Time";
      time = Time(hour: 10, minute: 00);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 300,
                    width: double.infinity,
                    child: Image.asset(
                      "assets/icons/profile.png",
                      fit: BoxFit.cover,
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.only(
                      left: 15,
                      right: 15,
                      top: 25,
                      bottom: 120,
                    ),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.beige,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(40),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  "John Silva",
                                  color: AppColors.primaryColor,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),

                                CustomText(
                                  "Gardening Specialist",
                                  color: AppColors.ash,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ],
                            ),

                            CustomText(
                              "Rs. 1000.00/hr",
                              color: AppColors.primaryColor,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ],
                        ),

                        const SizedBox(height: 25),

                        CustomText(
                          "Service Description",
                          color: AppColors.primaryColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),

                        const SizedBox(height: 5),

                        CustomText(
                          "I provide high-quality gardening services including lawn maintenance, landscape design, and seasonal planting. I bring all my own professional equipment to ensure your outdoor space looks perfect.",
                          color: AppColors.ash,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),

                        const SizedBox(height: 25),

                        CustomText(
                          "Ratings & Reviews",
                          color: AppColors.primaryColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),

                        const SizedBox(height: 10),

                        Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color:
                                AppColors.primaryColor.withOpacity(
                              0.2,
                            ),
                            borderRadius:
                                BorderRadius.circular(15),
                          ),
                          child: Row(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Column(
                                children: [
                                  CustomText(
                                    "4.8",
                                    fontSize: 32,
                                    fontWeight:
                                        FontWeight.bold,
                                  ),

                                  CommonRatingBar(
                                    initialRating: 4.8,
                                    itemSize: 15,
                                    onRatingUpdate:
                                        (rating) {
                                      Logger().i(rating);
                                    },
                                  ),

                                  const SizedBox(height: 5),

                                  CustomText(
                                    "124 Reviews",
                                    fontSize: 12,
                                    color: AppColors.ash,
                                  ),
                                ],
                              ),

                              const SizedBox(width: 25),

                              const Expanded(
                                child: Column(
                                  children: [
                                    RatingBar(
                                      label: "5",
                                      rating: 0.9,
                                    ),

                                    SizedBox(height: 8),

                                    RatingBar(
                                      label: "4",
                                      rating: 0.6,
                                    ),

                                    SizedBox(height: 8),

                                    RatingBar(
                                      label: "3",
                                      rating: 0.4,
                                    ),

                                    SizedBox(height: 8),

                                    RatingBar(
                                      label: "2",
                                      rating: 0.2,
                                    ),

                                    SizedBox(height: 8),

                                    RatingBar(
                                      label: "1",
                                      rating: 0.1,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 15),

                        ListView.builder(
                          shrinkWrap: true,
                          physics:
                              const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return const CustomerReviewCard();
                          },
                          itemCount: 7,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              top: 20,
              left: 20,
              child: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white,
                child: CommonBackButton(
                  color: AppColors.primaryColor,
                  size: 18,
                ),
              ),
            ),

            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                color: AppColors.beige,
                child: SafeArea(
                  top: false,
                  child: CustomButton(
                    text: "Book Service Now",
                    containerColor:
                        AppColors.primaryColor,
                    color: AppColors.beige,
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        builder: (context) {
                          return StatefulBuilder(
                            builder:
                                (context, setModalState) {
                              return Padding(
                                padding: EdgeInsets.only(
                                  bottom:
                                      MediaQuery.of(context)
                                          .viewInsets
                                          .bottom,
                                ),
                                child: Container(
                                  padding:
                                      const EdgeInsets.fromLTRB(
                                    15,
                                    30,
                                    15,
                                    40,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.beige,
                                    borderRadius:
                                        BorderRadius.circular(
                                      40,
                                    ),
                                  ),
                                  child:
                                      SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize:
                                          MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment
                                              .start,
                                      children: [
                                        CustomText(
                                          "Complete your Booking",
                                          color: AppColors
                                              .primaryColor,
                                          fontSize: 20,
                                          fontWeight:
                                              FontWeight.bold,
                                        ),

                                        const SizedBox(
                                          height: 20,
                                        ),

                                        NameNumberTextField(
                                          icon:
                                              Icons.person,
                                          hintText:
                                              "Your Name",
                                          controller:
                                              nameController,
                                        ),

                                        NameNumberTextField(
                                          icon:
                                              Icons.phone,
                                          hintText:
                                              "Phone Number",
                                          controller:
                                              phoneController,
                                        ),

                                        InkWell(
                                          onTap:
                                              () async {
                                            final dates =
                                                await Calendar.showCalendar(
                                              context,
                                            );

                                            if (dates !=
                                                    null &&
                                                dates
                                                    .isNotEmpty &&
                                                dates[0] !=
                                                    null) {
                                              setModalState(
                                                () {
                                                  selectedDate =
                                                      DateFormat(
                                                    'dd MMM yyyy',
                                                  ).format(
                                                    dates[0]!,
                                                  );
                                                },
                                              );
                                            }
                                          },
                                          child:
                                              TimeDateTile(
                                            icon: Icons
                                                .calendar_today_rounded,
                                            text:
                                                selectedDate,
                                          ),
                                        ),

                                        InkWell(
                                          onTap: () {
                                            TimePickerHelper.showTimePickerDialog(
                                              context,
                                              time: time,
                                              onChange:
                                                  (
                                                    selected,
                                                  ) {
                                                    setModalState(
                                                      () {
                                                        time =
                                                            selected;

                                                        selectedTime =
                                                            "${selected.hourOfPeriod.toString().padLeft(2, '0')}:${selected.minute.toString().padLeft(2, '0')} ${selected.period == DayPeriod.am ? "AM" : "PM"}";
                                                      },
                                                    );
                                                  },
                                            );
                                          },
                                          child:
                                              TimeDateTile(
                                            icon: Icons
                                                .access_time_rounded,
                                            text:
                                                selectedTime,
                                          ),
                                        ),

                                        const SizedBox(
                                          height: 10,
                                        ),

                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment
                                                  .spaceBetween,
                                          children: [
                                            CustomText(
                                              "Total Payment",
                                              color: AppColors
                                                  .primaryColor,
                                              fontSize:
                                                  15,
                                              fontWeight:
                                                  FontWeight
                                                      .bold,
                                            ),

                                            CustomText(
                                              "Rs.1000.00",
                                              color: AppColors
                                                  .primaryColor,
                                              fontSize:
                                                  14,
                                              fontWeight:
                                                  FontWeight
                                                      .bold,
                                            ),
                                          ],
                                        ),

                                        const SizedBox(
                                          height: 15,
                                        ),

                                        Align(
                                          alignment:
                                              Alignment
                                                  .bottomCenter,
                                          child:
                                              CustomButton(
                                            text:
                                                "Pay & Confirm",
                                            containerColor:
                                                AppColors
                                                    .primaryColor,
                                            color:
                                                AppColors
                                                    .beige,
                                            onTap:
                                                () {
                                              Navigator.pop(
                                                context,
                                              );

                                              showModalBottomSheet(
                                                context:
                                                    context,
                                                builder:
                                                    (
                                                      context,
                                                    ) {
                                                  return Container(
                                                    padding:
                                                        const EdgeInsets.only(
                                                      top:
                                                          10,
                                                      left:
                                                          10,
                                                      right:
                                                          10,
                                                      bottom:
                                                          20,
                                                    ),
                                                    decoration:
                                                        BoxDecoration(
                                                      color:
                                                          AppColors.beige,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                        40,
                                                      ),
                                                    ),
                                                    child:
                                                        Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment.center,
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        Container(
                                                          margin:
                                                              const EdgeInsets.symmetric(
                                                            horizontal:
                                                                20,
                                                            vertical:
                                                                10,
                                                          ),
                                                          decoration:
                                                              BoxDecoration(
                                                            border:
                                                                Border.all(
                                                              color:
                                                                  AppColors.primaryColor,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                              8,
                                                            ),
                                                          ),
                                                          child:
                                                              ListTile(
                                                            dense:
                                                                true,
                                                            contentPadding:
                                                                const EdgeInsets.symmetric(
                                                              horizontal:
                                                                  10,
                                                            ),
                                                            leading:
                                                                Icon(
                                                              Icons.credit_card_rounded,
                                                              color:
                                                                  AppColors.primaryColor,
                                                            ),
                                                            title:
                                                                CustomText(
                                                              "Master Card",
                                                              color:
                                                                  AppColors.primaryColor,
                                                              fontSize:
                                                                  15,
                                                              fontWeight:
                                                                  FontWeight.bold,
                                                            ),
                                                            subtitle:
                                                                CustomText(
                                                              "**** **** **** 1234",
                                                              color:
                                                                  AppColors.primaryColor,
                                                              fontSize:
                                                                  12,
                                                              fontWeight:
                                                                  FontWeight.bold,
                                                            ),
                                                          ),
                                                        ),

                                                        Padding(
                                                          padding:
                                                              const EdgeInsets.only(
                                                            top:
                                                                10,
                                                            bottom:
                                                                10,
                                                            left:
                                                                10,
                                                            right:
                                                                155,
                                                          ),
                                                          child:
                                                              FloatingActionButton.extended(
                                                            elevation:
                                                                0,
                                                            backgroundColor:
                                                                AppColors.beige,
                                                            icon:
                                                                Icon(
                                                              Icons.add_rounded,
                                                              color:
                                                                  AppColors.primaryColor,
                                                              size:
                                                                  25,
                                                            ),
                                                            label:
                                                                CustomText(
                                                              "Add New Payment Method",
                                                              color:
                                                                  AppColors.primaryColor,
                                                              fontWeight:
                                                                  FontWeight.bold,
                                                            ),
                                                            onPressed:
                                                                () {
                                                              Navigate.navigateTo(
                                                                context,
                                                                const PaymentMethodsScreen(),
                                                              );
                                                            },
                                                          ),
                                                        ),

                                                        CustomButton(
                                                          text:
                                                              "Confirm Payment",
                                                          color:
                                                              AppColors.beige,
                                                          containerColor:
                                                              AppColors.primaryColor,
                                                          onTap:
                                                              () {
                                                            SnackBarr.showSnackBar(
                                                              context,
                                                              "Payment successful!",
                                                              type:
                                                                  AnimatedSnackBarType.success,
                                                            );

                                                            Future.delayed(
                                                              const Duration(
                                                                seconds:
                                                                    1,
                                                              ),
                                                              () {
                                                                SnackBarr.showSnackBar(
                                                                  context,
                                                                  "Booking successful!",
                                                                  type:
                                                                      AnimatedSnackBarType.success,
                                                                );

                                                                Navigator.pop(
                                                                  context,
                                                                );

                                                                clearBookingFields();
                                                              },
                                                            );
                                                          },
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
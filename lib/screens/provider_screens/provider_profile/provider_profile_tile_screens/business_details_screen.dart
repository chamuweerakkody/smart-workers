import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/custom_textfield.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/widgets/profile_tile_screen_header.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class BusinessDetailsScreen extends StatefulWidget {
  const BusinessDetailsScreen({super.key});

  @override
  State<BusinessDetailsScreen> createState() => _BusinessDetailsScreenState();
}

class _BusinessDetailsScreenState extends State<BusinessDetailsScreen> {
  final TextEditingController _nameController = TextEditingController(text: "John Silva");
  final TextEditingController _idController = TextEditingController(text: "199512345678");
  final TextEditingController _locationController = TextEditingController(text: "Colombo, Sri Lanka");
  final TextEditingController _radiusController = TextEditingController(text: "15 km");
  
  final TextEditingController _bioController = TextEditingController(
    text: "Offering reliable domestic services. Expert in landscaping, garden design, pipe fittings, and fixing household water leaks."
  );

  final List<String> _availableServices = [
    "Gardener",
    "Plumber",
    "Electrician",
    "Carpenter",
    "Painter",
  ];

  final Map<String, Map<String, String>> _serviceDetails = {
    "Gardener": {"experience": "5 Years", "rate": "2500 LKR/hr"},
    "Plumber": {"experience": "3 Years", "rate": "3500 LKR/hr"},
  };

  final Map<String, TextEditingController> _experienceControllers = {};
  final Map<String, TextEditingController> _rateControllers = {};

  bool isEditing = false;
  bool isVerified = true;

  @override
  void initState() {
    super.initState();
    _serviceDetails.forEach((service, details) {
      _experienceControllers[service] = TextEditingController(text: details["experience"]);
      _rateControllers[service] = TextEditingController(text: details["rate"]);
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _idController.dispose();
    _locationController.dispose();
    _radiusController.dispose();
    _bioController.dispose();
    _experienceControllers.forEach((_, controller) => controller.dispose());
    _rateControllers.forEach((_, controller) => controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProfileTileScreenHeader(text: "Business Details"),
              
              SizedBox(height: 10),

              Container(
                padding: EdgeInsets.only(top: 20, left: 20, right: 20, bottom: 30),
                margin: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: AppColors.beige,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      isEditing ? "Update Your Business Information" : "Your Public Business Profile",
                      color: AppColors.primaryColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    Divider(
                      height: 30,
                      color: AppColors.darkBrown,
                      thickness: 1,
                    ),

                    if (!isEditing) ...[
                      infoTileWithWidget(
                        Icons.verified_user_rounded,
                        "Identity Verification",
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CustomText(
                                  _nameController.text,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryColor,
                                ),
                                SizedBox(width: 8),
                                if (isVerified)
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: Colors.green.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(Icons.check_circle, color: Colors.green, size: 12),
                                        SizedBox(width: 4),
                                        CustomText("Verified", fontSize: 11, color: Colors.green, fontWeight: FontWeight.bold),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                            SizedBox(height: 4),
                            CustomText(
                              "ID: ${_idController.text}",
                              fontSize: 13,
                              color: AppColors.ash,
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 10),
                      Divider(color: Colors.white),
                      SizedBox(height: 10),

                      infoTileWithWidget(
                        Icons.work_outline_rounded, 
                        "Offered Services & Pricing breakdown", 
                        _serviceDetails.isEmpty
                            ? CustomText("No services selected yet.", fontSize: 14, color: AppColors.primaryColor)
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: _serviceDetails.entries.map((entry) {
                                  return Padding(
                                    padding: EdgeInsets.only(bottom: 8.0),
                                    child: Row(
                                      children: [
                                        Chip(
                                          label: CustomText(entry.key, fontSize: 13, color: AppColors.beige),
                                          backgroundColor: AppColors.primaryColor,
                                          side: BorderSide.none,
                                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        ),
                                        SizedBox(width: 10),
                                        Expanded(
                                          child: CustomText(
                                            "${entry.value['experience']!}  •  ${entry.value['rate']!}",
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.primaryColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              ),
                      ),
                      
                      SizedBox(height: 10),
                      Divider(color: Colors.white),
                      SizedBox(height: 10),

                      infoTileWithWidget(
                        Icons.map_rounded,
                        "Service Coverage",
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.location_on_outlined, size: 16, color: AppColors.primaryColor),
                                SizedBox(width: 6),
                                CustomText("Location: ${_locationController.text}", fontSize: 14, color: AppColors.primaryColor),
                              ],
                            ),
                            SizedBox(height: 6),
                            Row(
                              children: [
                                Icon(Icons.explore_outlined, size: 16, color: AppColors.primaryColor),
                                SizedBox(width: 6),
                                CustomText("Travel Radius: ${_radiusController.text}", fontSize: 14, color: AppColors.primaryColor),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 10),
                      Divider(color: Colors.white),
                      SizedBox(height: 10),
                     
                      CustomText("Business About / Bio", fontSize: 12, color: AppColors.ash),
                      SizedBox(height: 5),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: CustomText(
                          _bioController.text.isEmpty ? "No bio provided yet." : _bioController.text,
                          fontSize: 14,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ] 
                    
                    else ...[
                      CustomTextField(
                        controller: _nameController,
                        hintText: "Enter your full name",
                        labelText: "Full Name",
                        color: AppColors.primaryColor,
                        containerColor: AppColors.beige,
                        icon: Icons.person_outline_rounded,
                      ),

                      SizedBox(height: 15),

                      CustomTextField(
                        controller: _idController,
                        hintText: "Enter ID or Passport number",
                        labelText: "ID Number",
                        color: AppColors.primaryColor,
                        containerColor: AppColors.beige,
                        icon: Icons.badge_outlined,
                      ),

                      SizedBox(height: 20),
                      Divider(color: Colors.white),
                      SizedBox(height: 10),

                      CustomText("Select Your Services", fontSize: 13, color: AppColors.ash),
                      SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: _availableServices.map((service) {
                          final isSelected = _serviceDetails.containsKey(service);
                          return FilterChip(
                            label: CustomText(
                              service, 
                              fontSize: 13,
                              color: isSelected ? AppColors.beige : AppColors.darkBrown
                            ),
                            selected: isSelected,
                            selectedColor: AppColors.primaryColor,
                            backgroundColor: Colors.transparent,
                            checkmarkColor: AppColors.beige,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: BorderSide(color: AppColors.primaryColor, width: 1),
                            ),
                            onSelected: (bool selected) {
                              setState(() {
                                if (selected) {
                                  _serviceDetails[service] = {"experience": "1 Year", "rate": "1500 LKR/hr"};
                                  _experienceControllers[service] = TextEditingController(text: "1 Year");
                                  _rateControllers[service] = TextEditingController(text: "1500 LKR/hr");
                                } else {
                                  _serviceDetails.remove(service);
                                  _experienceControllers[service]?.dispose();
                                  _rateControllers[service]?.dispose();
                                  _experienceControllers.remove(service);
                                  _rateControllers.remove(service);
                                }
                              });
                            },
                          );
                        }).toList(),
                      ),
                      
                      SizedBox(height: 20),
                      Divider(color: Colors.white),
                      SizedBox(height: 10),

                      if (_serviceDetails.isNotEmpty) ...[
                        ..._serviceDetails.keys.map((service) {
                          if (!_experienceControllers.containsKey(service)) {
                            _experienceControllers[service] = TextEditingController(text: _serviceDetails[service]?["experience"] ?? "1 Year");
                          }
                          if (!_rateControllers.containsKey(service)) {
                            _rateControllers[service] = TextEditingController(text: _serviceDetails[service]?["rate"] ?? "1500 LKR/hr");
                          }

                          return Container(
                            margin: EdgeInsets.only(bottom: 20),
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.primaryColor.withOpacity(0.2)),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  "$service Details", 
                                  fontWeight: FontWeight.bold, 
                                  fontSize: 14, 
                                  color: AppColors.primaryColor
                                ),
                                SizedBox(height: 12),
                                CustomTextField(
                                  controller: _experienceControllers[service]!,
                                  hintText: "e.g., 3 Years",
                                  labelText: "Experience Level",
                                  color: AppColors.primaryColor,
                                  containerColor: AppColors.beige,
                                  icon: Icons.timeline_rounded,
                                ),
                                SizedBox(height: 10),
                                CustomTextField(
                                  controller: _rateControllers[service]!,
                                  hintText: "e.g., 2500 LKR/hr",
                                  labelText: "Hourly Pricing Rate",
                                  color: AppColors.primaryColor,
                                  containerColor: AppColors.beige,
                                  icon: Icons.payments_outlined,
                                ),
                              ],
                            ),
                          );
                        }),
                        Divider(color: Colors.white),
                        SizedBox(height: 10),
                      ],

                      CustomTextField(
                        controller: _locationController,
                        hintText: "e.g., Colombo, Sri Lanka",
                        labelText: "Base Location",
                        color: AppColors.primaryColor,
                        containerColor: AppColors.beige,
                        icon: Icons.location_on_outlined,
                      ),

                      SizedBox(height: 15),

                      CustomTextField(
                        controller: _radiusController,
                        hintText: "e.g., 20 km",
                        labelText: "Travel Radius",
                        color: AppColors.primaryColor,
                        containerColor: AppColors.beige,
                        icon: Icons.explore_outlined,
                      ),

                      SizedBox(height: 15),

                      CustomTextField(
                        controller: _bioController,
                        hintText: "Tell your clients about your expertise...",
                        labelText: "Business Description / Bio",
                        color: AppColors.primaryColor,
                        containerColor: AppColors.beige,
                        icon: Icons.description_outlined,
                      ),
                    ],

                    SizedBox(height: 40),

                    Center(
                      child: CustomButton(
                        text: isEditing ? "Update business profile" : "Edit business profile",
                        onTap: () {
                          setState(() {
                            if (isEditing) {
                              Map<String, Map<String, String>> updatedDetails = {};
                              
                              _serviceDetails.forEach((service, _) {
                                if (_experienceControllers.containsKey(service) && _rateControllers.containsKey(service)) {
                                  updatedDetails[service] = {
                                    "experience": _experienceControllers[service]!.text,
                                    "rate": _rateControllers[service]!.text,
                                  };
                                }
                              });
                              
                              _serviceDetails.addAll(updatedDetails);
                            }
                            isEditing = !isEditing;
                          });
                        },
                        color: AppColors.beige,
                        containerColor: AppColors.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget infoTileWithWidget(IconData icon, String label, Widget contentWidget) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: AppColors.primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primaryColor, size: 20),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(label, fontSize: 12, color: AppColors.ash),
                SizedBox(height: 8),
                contentWidget,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_button.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/components/custom_textfield.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/screens/user_screens/user_profile/profile_tile_screens/widgets/profile_tile_screen_header.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class BusinessDetailsScreen extends StatefulWidget {
  const BusinessDetailsScreen({super.key});

  @override
  State<BusinessDetailsScreen> createState() => _BusinessDetailsScreenState();
}

class _BusinessDetailsScreenState extends State<BusinessDetailsScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _radiusController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();

  final List<String> _availableServices = [];

  final Map<String, Map<String, String>> _serviceDetails = {};

  final Map<String, TextEditingController> _experienceControllers = {};
  final Map<String, TextEditingController> _rateControllers = {};
  final Map<String, TextEditingController> _locationControllers = {};
  final Map<String, TextEditingController> _radiusControllers = {};
  final Map<String, TextEditingController> _descriptionControllers = {};

  bool isEditing = false;
  bool isVerified = true;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadBusinessProfile();
  }

  void _loadBusinessProfile() async {
    final dbServices = await DatabaseHelper.instance.getServices();
    _availableServices.clear();
    for (var s in dbServices) {
      _availableServices.add(s['name'] as String);
    }

    final profile = await DatabaseHelper.instance.getWorkerProfile(SessionManager.userId);
    if (profile != null) {
      _nameController.text = profile['name'] ?? '';
      _idController.text = profile['id_number'] ?? '';
      _locationController.text = profile['location'] ?? '';
      _radiusController.text = profile['travel_radius'] ?? '';
      _bioController.text = profile['bio'] ?? '';
      isVerified = profile['is_verified'] == 1;

      _serviceDetails.clear();
      final servicesList = profile['services'] as List<Map<String, dynamic>>?;
      if (servicesList != null) {
        for (var item in servicesList) {
          final sName = item['service_name'] as String;
          _serviceDetails[sName] = {
            "experience": item['experience'] ?? '1 Year',
            "rate": item['hourly_rate'] ?? '1500 LKR/hr',
            "location": item['location'] ?? 'Not Provided',
            "travel_radius": item['travel_radius'] ?? '0 km',
            "description": item['description'] ?? 'No description provided yet.',
          };
          if (!_availableServices.contains(sName)) {
            _availableServices.add(sName);
          }
        }
      }
    }

    _experienceControllers.forEach((_, controller) => controller.dispose());
    _rateControllers.forEach((_, controller) => controller.dispose());
    _locationControllers.forEach((_, controller) => controller.dispose());
    _radiusControllers.forEach((_, controller) => controller.dispose());
    _descriptionControllers.forEach((_, controller) => controller.dispose());

    _experienceControllers.clear();
    _rateControllers.clear();
    _locationControllers.clear();
    _radiusControllers.clear();
    _descriptionControllers.clear();

    _serviceDetails.forEach((service, details) {
      _experienceControllers[service] = TextEditingController(text: details["experience"]);
      _rateControllers[service] = TextEditingController(text: details["rate"]);
      _locationControllers[service] = TextEditingController(text: details["location"]);
      _radiusControllers[service] = TextEditingController(text: details["travel_radius"]);
      _descriptionControllers[service] = TextEditingController(text: details["description"]);
    });

    setState(() {
      _isLoading = false;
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
    _locationControllers.forEach((_, controller) => controller.dispose());
    _radiusControllers.forEach((_, controller) => controller.dispose());
    _descriptionControllers.forEach((_, controller) => controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProfileTileScreenHeader(text: "Business Details"),
                    
                    const SizedBox(height: 10),

                    Container(
                      padding: const EdgeInsets.only(top: 20, left: 20, right: 20, bottom: 30),
                      margin: const EdgeInsets.symmetric(horizontal: 10),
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
                                      const SizedBox(width: 8),
                                      if (isVerified)
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: Colors.green.withOpacity(0.2),
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: const Row(
                                            children: [
                                              Icon(Icons.check_circle, color: Colors.green, size: 12),
                                              SizedBox(width: 4),
                                              CustomText("Verified", fontSize: 11, color: Colors.green, fontWeight: FontWeight.bold),
                                            ],
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  CustomText(
                                    "ID: ${_idController.text}",
                                    fontSize: 13,
                                    color: AppColors.ash,
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 10),
                            const Divider(color: Colors.white),
                            const SizedBox(height: 10),

                            infoTileWithWidget(
                               Icons.work_outline_rounded, 
                               "Offered Services & Pricing breakdown", 
                               _serviceDetails.isEmpty
                                   ? CustomText("No services selected yet.", fontSize: 14, color: AppColors.primaryColor)
                                   : Column(
                                       crossAxisAlignment: CrossAxisAlignment.start,
                                       children: _serviceDetails.entries.map((entry) {
                                         final sName = entry.key;
                                         final exp = entry.value['experience'] ?? '1 Year';
                                         final rate = entry.value['rate'] ?? '1500 LKR/hr';
                                         final loc = entry.value['location'] ?? 'Not Provided';
                                         final rad = entry.value['travel_radius'] ?? '0 km';
                                         final desc = entry.value['description'] ?? 'No description provided yet.';
                                         
                                         return Container(
                                           margin: const EdgeInsets.only(bottom: 15),
                                           padding: const EdgeInsets.all(12),
                                           decoration: BoxDecoration(
                                             color: AppColors.primaryColor.withOpacity(0.05),
                                             borderRadius: BorderRadius.circular(12),
                                             border: Border.all(color: AppColors.primaryColor.withOpacity(0.15)),
                                           ),
                                           child: Column(
                                             crossAxisAlignment: CrossAxisAlignment.start,
                                             children: [
                                               Row(
                                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                 children: [
                                                   Chip(
                                                     label: CustomText(sName, fontSize: 13, color: AppColors.beige, fontWeight: FontWeight.bold),
                                                     backgroundColor: AppColors.primaryColor,
                                                     side: BorderSide.none,
                                                     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                                   ),
                                                   CustomText(
                                                     "$exp  •  $rate",
                                                     fontSize: 13,
                                                     fontWeight: FontWeight.bold,
                                                     color: AppColors.primaryColor,
                                                   ),
                                                 ],
                                               ),
                                               const Divider(height: 16),
                                               Row(
                                                 children: [
                                                   Icon(Icons.location_on_outlined, size: 14, color: AppColors.primaryColor),
                                                   const SizedBox(width: 6),
                                                   Expanded(
                                                     child: CustomText("Location: $loc", fontSize: 13, color: AppColors.primaryColor),
                                                   ),
                                                 ],
                                               ),
                                               const SizedBox(height: 6),
                                               Row(
                                                 children: [
                                                   Icon(Icons.explore_outlined, size: 14, color: AppColors.primaryColor),
                                                   const SizedBox(width: 6),
                                                   Expanded(
                                                     child: CustomText("Travel Radius: $rad", fontSize: 13, color: AppColors.primaryColor),
                                                   ),
                                                 ],
                                               ),
                                               const SizedBox(height: 6),
                                               Row(
                                                 crossAxisAlignment: CrossAxisAlignment.start,
                                                 children: [
                                                   Icon(Icons.description_outlined, size: 14, color: AppColors.primaryColor),
                                                   const SizedBox(width: 6),
                                                   Expanded(
                                                     child: CustomText(
                                                       "About: $desc",
                                                       fontSize: 13,
                                                       color: AppColors.primaryColor.withOpacity(0.85),
                                                     ),
                                                   ),
                                                 ],
                                               ),
                                             ],
                                           ),
                                         );
                                       }).toList(),
                                     ),
                             ),

                            const SizedBox(height: 10),
                            const Divider(color: Colors.white),
                            const SizedBox(height: 10),

                            infoTileWithWidget(
                              Icons.map_rounded,
                              "Service Coverage",
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.location_on_outlined, size: 16, color: AppColors.primaryColor),
                                      const SizedBox(width: 6),
                                      CustomText("Location: ${_locationController.text}", fontSize: 14, color: AppColors.primaryColor),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      Icon(Icons.explore_outlined, size: 16, color: AppColors.primaryColor),
                                      const SizedBox(width: 6),
                                      CustomText("Travel Radius: ${_radiusController.text}", fontSize: 14, color: AppColors.primaryColor),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 10),
                            const Divider(color: Colors.white),
                            const SizedBox(height: 10),
                           
                            CustomText("Business About / Bio", fontSize: 12, color: AppColors.ash),
                            const SizedBox(height: 5),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(12),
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

                            const SizedBox(height: 15),

                            CustomTextField(
                              controller: _idController,
                              hintText: "Enter ID or Passport number",
                              labelText: "ID Number",
                              color: AppColors.primaryColor,
                              containerColor: AppColors.beige,
                              icon: Icons.badge_outlined,
                            ),

                            const SizedBox(height: 20),
                            const Divider(color: Colors.white),
                            const SizedBox(height: 10),

                            CustomText("Select Your Services", fontSize: 13, color: AppColors.ash),
                            const SizedBox(height: 8),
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
                                         _serviceDetails[service] = {
                                           "experience": "1 Year",
                                           "rate": "1500 LKR/hr",
                                           "location": "Not Provided",
                                           "travel_radius": "0 km",
                                           "description": "No description provided yet.",
                                         };
                                         _experienceControllers[service] = TextEditingController(text: "1 Year");
                                         _rateControllers[service] = TextEditingController(text: "1500 LKR/hr");
                                         _locationControllers[service] = TextEditingController(text: "Not Provided");
                                         _radiusControllers[service] = TextEditingController(text: "0 km");
                                         _descriptionControllers[service] = TextEditingController(text: "No description provided yet.");
                                       } else {
                                         _serviceDetails.remove(service);
                                         _experienceControllers[service]?.dispose();
                                         _rateControllers[service]?.dispose();
                                         _locationControllers[service]?.dispose();
                                         _radiusControllers[service]?.dispose();
                                         _descriptionControllers[service]?.dispose();
                                         _experienceControllers.remove(service);
                                         _rateControllers.remove(service);
                                         _locationControllers.remove(service);
                                         _radiusControllers.remove(service);
                                         _descriptionControllers.remove(service);
                                       }
                                     });
                                   },
                                );
                              }).toList(),
                            ),
                            
                            const SizedBox(height: 20),
                            const Divider(color: Colors.white),
                            const SizedBox(height: 10),

                            if (_serviceDetails.isNotEmpty) ...[
                               ..._serviceDetails.keys.map((service) {
                                 if (!_experienceControllers.containsKey(service)) {
                                   _experienceControllers[service] = TextEditingController(text: _serviceDetails[service]?["experience"] ?? "1 Year");
                                 }
                                 if (!_rateControllers.containsKey(service)) {
                                   _rateControllers[service] = TextEditingController(text: _serviceDetails[service]?["rate"] ?? "1500 LKR/hr");
                                 }
                                 if (!_locationControllers.containsKey(service)) {
                                   _locationControllers[service] = TextEditingController(text: _serviceDetails[service]?["location"] ?? "Not Provided");
                                 }
                                 if (!_radiusControllers.containsKey(service)) {
                                   _radiusControllers[service] = TextEditingController(text: _serviceDetails[service]?["travel_radius"] ?? "0 km");
                                 }
                                 if (!_descriptionControllers.containsKey(service)) {
                                   _descriptionControllers[service] = TextEditingController(text: _serviceDetails[service]?["description"] ?? "No description provided yet.");
                                 }

                                 return Container(
                                   margin: const EdgeInsets.only(bottom: 20),
                                   padding: const EdgeInsets.all(12),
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
                                       const SizedBox(height: 12),
                                       CustomTextField(
                                         controller: _experienceControllers[service]!,
                                         hintText: "e.g., 3 Years",
                                         labelText: "Experience Level",
                                         color: AppColors.primaryColor,
                                         containerColor: AppColors.beige,
                                         icon: Icons.timeline_rounded,
                                       ),
                                       const SizedBox(height: 10),
                                       CustomTextField(
                                         controller: _rateControllers[service]!,
                                         hintText: "e.g., 2500 LKR/hr",
                                         labelText: "Hourly Pricing Rate",
                                         color: AppColors.primaryColor,
                                         containerColor: AppColors.beige,
                                         icon: Icons.payments_outlined,
                                       ),
                                       const SizedBox(height: 10),
                                       CustomTextField(
                                         controller: _locationControllers[service]!,
                                         hintText: "e.g., Colombo, Sri Lanka",
                                         labelText: "Base Location",
                                         color: AppColors.primaryColor,
                                         containerColor: AppColors.beige,
                                         icon: Icons.location_on_outlined,
                                       ),
                                       const SizedBox(height: 10),
                                       CustomTextField(
                                         controller: _radiusControllers[service]!,
                                         hintText: "e.g., 20 km",
                                         labelText: "Travel Radius",
                                         color: AppColors.primaryColor,
                                         containerColor: AppColors.beige,
                                         icon: Icons.explore_outlined,
                                       ),
                                       const SizedBox(height: 10),
                                       CustomTextField(
                                         controller: _descriptionControllers[service]!,
                                         hintText: "About your $service service...",
                                         labelText: "Service Description / Bio",
                                         color: AppColors.primaryColor,
                                         containerColor: AppColors.beige,
                                         icon: Icons.description_outlined,
                                       ),
                                     ],
                                   ),
                                 );
                               }),
                             ],
                          ],

                          const SizedBox(height: 40),

                          Center(
                            child: CustomButton(
                              text: isEditing ? "Update business profile" : "Edit business profile",
                              onTap: () async {
                                if (isEditing) {
                                  // Validation check: ID Number is required
                                  final idVal = _idController.text.trim();
                                  if (idVal.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text("ID Number is required."),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                    return;
                                  }

                                  // Validation check: Base Location, Travel Radius, Experience, Rate are mandatory and must follow numeric rules
                                  for (var service in _serviceDetails.keys) {
                                    final loc = _locationControllers[service]?.text.trim() ?? '';
                                    final rad = _radiusControllers[service]?.text.trim() ?? '';
                                    final exp = _experienceControllers[service]?.text.trim() ?? '';
                                    final rate = _rateControllers[service]?.text.trim() ?? '';

                                    if (loc.isEmpty || loc.toLowerCase() == 'not provided') {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text("Base Location is required for $service."),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    // Validate Experience (number only)
                                    final expClean = exp.toLowerCase().replaceAll('years', '').replaceAll('year', '').trim();
                                    final isExpNumeric = RegExp(r'^\d+$').hasMatch(expClean);
                                    if (!isExpNumeric) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text("Experience level for $service must be a number (e.g. 1 or 5)."),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    // Validate Travel Radius (number only)
                                    final radClean = rad.toLowerCase().replaceAll('km', '').trim();
                                    final isRadNumeric = RegExp(r'^\d+$').hasMatch(radClean);
                                    if (!isRadNumeric || radClean == '0') {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text("Travel Radius is required and must be a number for $service (e.g. 10 or 15)."),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    // Validate Pricing Rate (number only)
                                    final rateClean = rate.toLowerCase()
                                        .replaceAll('lkr/hr', '')
                                        .replaceAll('lkr', '')
                                        .replaceAll('rs.', '')
                                        .replaceAll('rs', '')
                                        .replaceAll('/hr', '')
                                        .trim();
                                    final isRateNumeric = RegExp(r'^\d+(\.\d+)?$').hasMatch(rateClean);
                                    if (!isRateNumeric) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text("Hourly Pricing Rate for $service must be a number (e.g. 1500)."),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }
                                  }

                                  Map<String, Map<String, String>> updatedDetails = {};
                                  
                                  _serviceDetails.forEach((service, _) {
                                    if (_experienceControllers.containsKey(service) &&
                                        _rateControllers.containsKey(service) &&
                                        _locationControllers.containsKey(service) &&
                                        _radiusControllers.containsKey(service) &&
                                        _descriptionControllers.containsKey(service)) {
                                      
                                      String rawLoc = _locationControllers[service]!.text.trim();
                                      if (rawLoc.isNotEmpty && !rawLoc.toLowerCase().contains("sri lanka")) {
                                        rawLoc = "$rawLoc, Sri Lanka";
                                        _locationControllers[service]!.text = rawLoc;
                                      }

                                      // Format Experience
                                      final expClean = _experienceControllers[service]!.text.toLowerCase()
                                          .replaceAll('years', '')
                                          .replaceAll('year', '')
                                          .trim();
                                      final intValue = int.tryParse(expClean) ?? 1;
                                      final formattedExp = intValue == 1 ? "$intValue Year" : "$intValue Years";
                                      _experienceControllers[service]!.text = formattedExp;

                                      // Format Travel Radius
                                      final radClean = _radiusControllers[service]!.text.toLowerCase()
                                          .replaceAll('km', '')
                                          .trim();
                                      final formattedRad = "$radClean km";
                                      _radiusControllers[service]!.text = formattedRad;

                                      // Format Pricing Rate
                                      final rateClean = _rateControllers[service]!.text.toLowerCase()
                                          .replaceAll('lkr/hr', '')
                                          .replaceAll('lkr', '')
                                          .replaceAll('rs.', '')
                                          .replaceAll('rs', '')
                                          .replaceAll('/hr', '')
                                          .trim();
                                      final formattedRate = "$rateClean LKR/hr";
                                      _rateControllers[service]!.text = formattedRate;

                                      updatedDetails[service] = {
                                        "experience": formattedExp,
                                        "rate": formattedRate,
                                        "location": rawLoc,
                                        "travel_radius": formattedRad,
                                        "description": _descriptionControllers[service]!.text.trim(),
                                      };
                                    }
                                  });

                                  // Update SQLite
                                  await DatabaseHelper.instance.updateWorkerDetails(
                                    userId: SessionManager.userId,
                                    name: _nameController.text.trim(),
                                    idNumber: _idController.text.trim(),
                                    location: updatedDetails.values.isNotEmpty ? updatedDetails.values.first['location']! : 'Not Provided',
                                    travelRadius: updatedDetails.values.isNotEmpty ? updatedDetails.values.first['travel_radius']! : '0 km',
                                    bio: updatedDetails.values.isNotEmpty ? updatedDetails.values.first['description']! : 'No bio',
                                    services: updatedDetails,
                                  );

                                  setState(() {
                                    _serviceDetails.clear();
                                    _serviceDetails.addAll(updatedDetails);
                                    isEditing = false;
                                  });

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("Business profile updated successfully!")),
                                  );
                                } else {
                                  setState(() {
                                    isEditing = true;
                                  });
                                }
                              },
                              color: AppColors.beige,
                              containerColor: AppColors.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
      ),
    );
  }

  Widget infoTileWithWidget(IconData icon, String label, Widget contentWidget) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primaryColor, size: 20),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(label, fontSize: 12, color: AppColors.ash),
                const SizedBox(height: 8),
                contentWidget,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
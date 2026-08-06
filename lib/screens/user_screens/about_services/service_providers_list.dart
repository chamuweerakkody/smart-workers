import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/screens/user_screens/about_services/widgets/service_providers_list_card.dart';
import 'package:smart_workers/screens/user_screens/about_services/widgets/service_providers_list_screen_header.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ServiceProvidersList extends StatefulWidget {
  const ServiceProvidersList({required this.serviceName, super.key});

  final String serviceName;

  @override
  State<ServiceProvidersList> createState() => _ServiceProvidersListState();
}

class _ServiceProvidersListState extends State<ServiceProvidersList> {
  final TextEditingController _locationController = TextEditingController();
  List<Map<String, dynamic>> _allProviders = [];
  List<Map<String, dynamic>> _filteredProviders = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProviders();
    _locationController.addListener(_onLocationChanged);
  }

  @override
  void dispose() {
    _locationController.removeListener(_onLocationChanged);
    _locationController.dispose();
    super.dispose();
  }

  void _loadProviders() async {
    final providers = await DatabaseHelper.instance.getProvidersByService(widget.serviceName);
    setState(() {
      _allProviders = providers;
      _filteredProviders = providers;
      _isLoading = false;
    });
  }

  void _onLocationChanged() {
    final query = _locationController.text.toLowerCase().trim();
    setState(() {
      if (query.isEmpty) {
        _filteredProviders = List.from(_allProviders);
      } else {
        _filteredProviders = _allProviders.where((p) {
          final loc = (p["location"] ?? "").toString().toLowerCase();
          return loc.contains(query);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            ServiceProvidersListScreenHeader(text: widget.serviceName),
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.beige,
                  borderRadius: BorderRadius.circular(8)
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      "Our verified professionals provide top-tier ${widget.serviceName.toLowerCase()}s care, ensuring quality results and reliability. From routine maintenance to specialized projects, get the help you need today.",
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.beige,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: AppColors.primaryColor),
                      ),
                      width: double.infinity,
                      height: 50,
                      child: TextField(
                        controller: _locationController,
                        obscureText: false,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(vertical: 10),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(100),
                            borderSide: const BorderSide(color: Colors.transparent),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(100),
                            borderSide: const BorderSide(color: Colors.transparent),
                          ),
                          prefixIcon: Icon(
                            Icons.location_pin,
                            color: AppColors.primaryColor,
                          ),
                          label: CustomText(
                            "Search by location",
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),
                    CustomText(
                      "Available Specialists",
                      color: AppColors.darkBrown,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: _isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : _filteredProviders.isEmpty
                              ? Center(
                                  child: CustomText(
                                    "No specialists found in this location.",
                                    color: AppColors.ash,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                )
                              : ListView.separated(
                                  itemBuilder: (context, index) {
                                    final provider = _filteredProviders[index];
                                    return ServiceProvidersListCard(provider: provider);
                                  },
                                  separatorBuilder: (context, index) {
                                    return const SizedBox(height: 8);
                                  },
                                  itemCount: _filteredProviders.length,
                                ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

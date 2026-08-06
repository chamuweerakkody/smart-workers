import 'dart:async';
import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/screens/provider_screens/provider_chat/widgets/inbox_card.dart.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class ProviderInbox extends StatefulWidget {
  const ProviderInbox({super.key});

  @override
  State<ProviderInbox> createState() => _ProviderInboxState();
}

class _ProviderInboxState extends State<ProviderInbox> {
  List<Map<String, dynamic>> _inbox = [];
  bool _isLoading = true;
  Timer? _inboxTimer;

  @override
  void initState() {
    super.initState();
    _loadInbox();
    _inboxTimer = Timer.periodic(const Duration(seconds: 2), (_) => _loadInbox(silent: true));
  }

  @override
  void dispose() {
    _inboxTimer?.cancel();
    super.dispose();
  }

  void _loadInbox({bool silent = false}) async {
    if (!silent && mounted) {
      setState(() {
        _isLoading = true;
      });
    }
    final list = await DatabaseHelper.instance.getInboxFor(SessionManager.userId);
    if (!mounted) return;
    setState(() {
      _inbox = list;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            Center(
              child: CustomText(
                "Inbox",
                color: AppColors.darkBrown,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Divider(color: AppColors.darkBrown, thickness: 1),
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : _inbox.isEmpty
                      ? Center(
                          child: CustomText(
                            "Your inbox is empty.",
                            color: AppColors.darkBrown.withOpacity(0.5),
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      : ListView.separated(
                          itemBuilder: (context, index) {
                            final conv = _inbox[index];
                            return InboxCard(conversation: conv);
                          },
                          separatorBuilder: (context, index) {
                            return const SizedBox(height: 2);
                          },
                          itemCount: _inbox.length,
                        ),
            )
          ],
        ),
      ),
    );
  }
}
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/helpers/session_manager.dart';
import 'package:smart_workers/screens/user_screens/user_chat/widgets/chat_bubble.dart';
import 'package:smart_workers/screens/provider_screens/provider_chat/widgets/message_typing_widget.dart';
import 'package:smart_workers/screens/user_screens/user_chat/widgets/user_chat_header.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/screens/provider_screens/provider_tasks/provider_tasks.dart';

class ProviderChat extends StatefulWidget {
  const ProviderChat({this.contactId = 1, this.contactName = "Chamudi Weerakkody", super.key});

  final int contactId;
  final String contactName;

  @override
  State<ProviderChat> createState() => _ProviderChatState();
}

class _ProviderChatState extends State<ProviderChat> {
  final ScrollController _scrollController = ScrollController();
  List<Map<String, dynamic>> _messages = [];
  bool _isLoading = true;
  Timer? _refreshTimer;
  String _profilePicture = 'default';

  @override
  void initState() {
    super.initState();
    _loadContactProfile();
    _loadMessages();
    _refreshTimer = Timer.periodic(const Duration(seconds: 2), (_) => _loadMessages(silent: true));
  }

  void _loadContactProfile() async {
    final contact = await DatabaseHelper.instance.getUserById(widget.contactId);
    if (contact != null && mounted) {
      setState(() {
        _profilePicture = contact['profile_picture'] ?? 'default';
      });
    }
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  void _loadMessages({bool silent = false}) async {
    await DatabaseHelper.instance.markMessagesAsRead(SessionManager.userId, widget.contactId);
    final list = await DatabaseHelper.instance.getMessagesBetween(
      SessionManager.userId, 
      widget.contactId,
    );
    if (!mounted) return;
    setState(() {
      _messages = list;
      _isLoading = false;
    });

    if (!silent) {
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _handleSendMessage(String text) async {
    if (text.trim().isEmpty) return;

    await DatabaseHelper.instance.sendMessage(
      SessionManager.userId,
      widget.contactId,
      text.trim(),
    );

    _loadMessages();
  }
  
  void _handleBackNavigation() {
    TaskManager.activeTabNotifier.value = 2;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final currentUserId = SessionManager.userId;

    return PopScope(
      canPop: false, 
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _handleBackNavigation();
      },
      child: Scaffold(
        backgroundColor: AppColors.darkBrown,
        body: SafeArea(
          child: Column(
            children: [
              GestureDetector(
                onTap: _handleBackNavigation,
                child: AbsorbPointer(
                  absorbing: false,
                  child: UserChatHeader(
                    contactName: widget.contactName,
                    profilePicture: _profilePicture,
                  ),
                ),
              ),
              Divider(color: AppColors.primaryColor, thickness: 1),
              const SizedBox(height: 10),

              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _messages.isEmpty
                        ? Center(
                            child: CustomText(
                              "No messages yet.",
                              color: AppColors.beige.withOpacity(0.5),
                              fontSize: 15,
                            ),
                          )
                        : ListView.separated(
                            controller: _scrollController,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            itemBuilder: (context, index) {
                              final msg = _messages[index];
                              final isSender = msg['sender_id'] == currentUserId;
                              final time = DateFormat('hh:mm a').format(
                                DateTime.fromMillisecondsSinceEpoch(msg['timestamp']),
                              );
                              return ChatBubble(
                                text: msg['content'] ?? '',
                                isSender: isSender,
                                time: time,
                              );
                            },
                            separatorBuilder: (context, index) {
                              return const SizedBox(height: 8);
                            },
                            itemCount: _messages.length,
                          ),
              ),

              MessageTypingWidget(onSend: _handleSendMessage),
            ],
          ),
        ),
      ),
    );
  }
}
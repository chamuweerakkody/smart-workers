import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/database/database_helper.dart';
import 'package:smart_workers/screens/user_screens/user_chat/widgets/chat_bubble.dart';
import 'package:smart_workers/screens/user_screens/user_chat/widgets/message_typing_widget.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class AdminSupportChatScreen extends StatefulWidget {
  const AdminSupportChatScreen({
    required this.userId,
    required this.userName,
    required this.supportId,
    required this.userRole,
    super.key,
  });

  final int userId;
  final String userName;
  final int supportId;
  final String userRole;

  @override
  State<AdminSupportChatScreen> createState() => _AdminSupportChatScreenState();
}

class _AdminSupportChatScreenState extends State<AdminSupportChatScreen> {
  final ScrollController _scrollController = ScrollController();
  List<Map<String, dynamic>> _messages = [];
  bool _isLoading = true;
  Timer? _refreshTimer;
  String _profilePicture = 'default';

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
    _loadMessages();
    // Refresh messages periodically to check for client replies
    _refreshTimer = Timer.periodic(const Duration(seconds: 2), (_) => _loadMessages(silent: true));
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  void _loadUserProfile() async {
    final user = await DatabaseHelper.instance.getUserById(widget.userId);
    if (user != null && mounted) {
      setState(() {
        _profilePicture = user['profile_picture'] ?? 'default';
      });
    }
  }

  void _loadMessages({bool silent = false}) async {
    // Support acts as the recipient of the client's messages, so mark messages from client to support as read
    await DatabaseHelper.instance.markMessagesAsRead(widget.supportId, widget.userId);
    final list = await DatabaseHelper.instance.getMessagesBetween(
      widget.userId,
      widget.supportId,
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

    // Send message as support ID (-99 or -100) to the client/worker
    await DatabaseHelper.instance.sendMessage(
      widget.supportId,
      widget.userId,
      text.trim(),
    );

    _loadMessages();
  }

  Widget _buildProfileImage() {
    if (_profilePicture == 'default' || _profilePicture.isEmpty) {
      return Image.asset(
        "assets/icons/profile.png",
        width: 40,
        height: 40,
      );
    }
    final file = File(_profilePicture);
    if (file.existsSync()) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: Image.file(
          file,
          width: 40,
          height: 40,
          fit: BoxFit.cover,
        ),
      );
    }
    return Image.asset(
      "assets/icons/profile.png",
      width: 40,
      height: 40,
    );
  }

  @override
  Widget build(BuildContext context) {
    final supportName = widget.supportId == -99 ? "Customer Support" : "Provider Support";

    return Scaffold(
      backgroundColor: AppColors.darkBrown,
      appBar: AppBar(
        backgroundColor: AppColors.darkBrown,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded, color: AppColors.primaryColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.primaryColor),
                shape: BoxShape.circle,
              ),
              child: _buildProfileImage(),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    widget.userName,
                    color: AppColors.primaryColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  CustomText(
                    "${widget.userRole} via $supportName",
                    // ignore: deprecated_member_use
                    color: AppColors.beige.withOpacity(0.7),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Divider(color: AppColors.primaryColor, thickness: 1),
            const SizedBox(height: 10),
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : _messages.isEmpty
                      ? Center(
                          child: CustomText(
                            "No messages yet. Send a greeting to start help!",
                            // ignore: deprecated_member_use
                            color: AppColors.beige.withOpacity(0.5),
                            fontSize: 15,
                          ),
                        )
                      : Container(
                          color: AppColors.darkBrown,
                          child: ListView.separated(
                            controller: _scrollController,
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                            itemBuilder: (context, index) {
                              final msg = _messages[index];
                              // Admin is the sender if sender_id matches supportId (-99 or -100)
                              final isSender = msg['sender_id'] == widget.supportId;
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
            ),
            MessageTypingWidget(onSend: _handleSendMessage),
          ],
        ),
      ),
    );
  }
}

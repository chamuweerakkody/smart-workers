import 'package:flutter/material.dart';
import 'package:smart_workers/screens/user_screens/user_chat/widgets/chat_bubble.dart';
import 'package:smart_workers/screens/user_screens/user_chat/widgets/message_typing_widget.dart';
import 'package:smart_workers/screens/user_screens/user_chat/widgets/user_chat_header.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';
import 'package:smart_workers/screens/provider_screens/provider_tasks/provider_tasks.dart';

class ProviderChat extends StatefulWidget {
  const ProviderChat({super.key});

  @override
  State<ProviderChat> createState() => _ProviderChatState();
}

class _ProviderChatState extends State<ProviderChat> {
  
  void _handleBackNavigation() {
    TaskManager.activeTabNotifier.value = 2;
    
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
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
                  child: UserChatHeader(),
                ),
              ),
              Divider(color: AppColors.primaryColor, thickness: 1),
               SizedBox(height: 10),

              Expanded(
                child: ListView.separated(
                  itemBuilder: (context, index) {
                    return ChatBubble(isSender: index % 2 == 0);
                  },
                  separatorBuilder: (context, index) {
                    return  SizedBox(height: 2);
                  },
                  itemCount: 20,
                ),
              ),

              MessageTypingWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
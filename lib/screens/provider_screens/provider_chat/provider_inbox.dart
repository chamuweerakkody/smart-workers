import 'package:flutter/material.dart';
import 'package:smart_workers/components/custom_text.dart';
import 'package:smart_workers/screens/user_screens/user_chat/widgets/inbox_card.dart.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';
import 'package:smart_workers/screens/provider_screens/provider_chat/provider_chat.dart';

class ProviderInbox extends StatefulWidget {
  const ProviderInbox({super.key});

  @override
  State<ProviderInbox> createState() => _ProviderInboxState();
}

class _ProviderInboxState extends State<ProviderInbox> {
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
              child: ListView.separated(
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) =>  ProviderChat()),
                      );
                    },
                    child: InboxCard(),
                  );
                }, 
                separatorBuilder: (context, index) {
                  return  SizedBox(height: 2);
                }, 
                itemCount: 3
              ),
            )
          ],
        ),
      ),
    );
  }
}
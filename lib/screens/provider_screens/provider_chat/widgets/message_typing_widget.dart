import 'package:flutter/material.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class MessageTypingWidget extends StatefulWidget {
  const MessageTypingWidget({
    required this.onSend,
    super.key,
  });

  final Function(String) onSend;

  @override
  State<MessageTypingWidget> createState() => _MessageTypingWidgetState();
}

class _MessageTypingWidgetState extends State<MessageTypingWidget> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleSend() {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      widget.onSend(text);
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.darkBrown,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.beige,
                borderRadius: BorderRadius.circular(25),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: TextField(
                controller: _controller,
                style: const TextStyle(
                  color: AppColors.primaryColor,
                  fontSize: 16,
                ),
                decoration: const InputDecoration(
                  hintText: "Type a message...",
                  hintStyle: TextStyle(
                    color: AppColors.ash,
                    fontSize: 15,
                  ),
                  border: InputBorder.none,
                ),
                onSubmitted: (_) => _handleSend(),
              ),
            ),
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            backgroundColor: AppColors.yellow,
            radius: 22,
            child: IconButton(
              icon: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
              onPressed: _handleSend,
            ),
          ),
        ],
      ),
    );
  }
}

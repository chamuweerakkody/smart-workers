import 'dart:io';
import 'package:flutter/material.dart';

class AvatarWidget extends StatelessWidget {
  const AvatarWidget({
    required this.avatarType,
    this.size = 70.0,
    this.iconSize = 40.0,
    super.key,
  });

  final String avatarType;
  final double size;
  final double iconSize;

  static const List<Map<String, dynamic>> avatarOptions = [
    {
      'type': 'style1',
      'name': 'General Classic',
      'bgColor': Color(0xFFE3F2FD),
      'icon': Icons.face_rounded,
      'color': Colors.blue,
    },
    {
      'type': 'style2',
      'name': 'Specialist Orange',
      'bgColor': Color(0xFFFFF3E0),
      'icon': Icons.construction_rounded,
      'color': Colors.orange,
    },
    {
      'type': 'style3',
      'name': 'Gardener Green',
      'bgColor': Color(0xFFE8F5E9),
      'icon': Icons.yard_rounded,
      'color': Colors.green,
    },
    {
      'type': 'style4',
      'name': 'Support Purple',
      'bgColor': Color(0xFFF3E5F5),
      'icon': Icons.support_agent_rounded,
      'color': Colors.purple,
    },
    {
      'type': 'style5',
      'name': 'Electrician Amber',
      'bgColor': Color(0xFFFFF8E1),
      'icon': Icons.bolt_rounded,
      'color': Colors.amber,
    },
    {
      'type': 'style6',
      'name': 'Creative Red',
      'bgColor': Color(0xFFFFEBEE),
      'icon': Icons.brush_rounded,
      'color': Colors.red,
    },
  ];

  @override
  Widget build(BuildContext context) {
    if (avatarType.isNotEmpty && !avatarType.startsWith('style') && avatarType != 'default') {
      final file = File(avatarType);
      if (file.existsSync()) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(size),
          child: Image.file(
            file,
            width: size,
            height: size,
            fit: BoxFit.cover,
          ),
        );
      }
    }

    if (avatarType == 'default' || avatarType.isEmpty) {
      return Image.asset(
        "assets/icons/profile.png",
        width: size,
        height: size,
      );
    }

    final option = avatarOptions.firstWhere(
      (element) => element['type'] == avatarType,
      orElse: () => avatarOptions[0],
    );

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: option['bgColor'] as Color,
        shape: BoxShape.circle,
        border: Border.all(
          color: (option['color'] as Color).withOpacity(0.5),
          width: 2,
        ),
      ),
      child: Center(
        child: Icon(
          option['icon'] as IconData,
          size: iconSize,
          color: option['color'] as Color,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class CommonRatingBar extends StatelessWidget {
  const CommonRatingBar({
    super.key,
    this.initialRating = 3,
    this.itemSize = 25,
    this.allowHalfRating = true,
    required this.onRatingUpdate,
  });

  final double initialRating;
  final double itemSize;
  final bool allowHalfRating;
  final Function(double) onRatingUpdate;

  @override
  Widget build(BuildContext context) {
    return RatingBar.builder(
      initialRating: initialRating,
      minRating: 1,
      direction: Axis.horizontal,
      allowHalfRating: allowHalfRating,
      itemCount: 5,
      itemSize: itemSize,
      itemPadding: const EdgeInsets.symmetric(horizontal: 4),
      itemBuilder: (context, index) {
        return const Icon(
          Icons.star,
          color: Colors.amber,
        );
      },
      onRatingUpdate: onRatingUpdate,
    );
  }
}
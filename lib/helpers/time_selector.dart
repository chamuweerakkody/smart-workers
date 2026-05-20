import 'package:flutter/material.dart';
import 'package:day_night_time_picker/day_night_time_picker.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class TimePickerHelper {
  static Future<void> showTimePickerDialog(
    BuildContext context, {
    required Time time,
    required Function(Time) onChange,
  }) async {
    Navigator.of(context).push(
      showPicker(
        context: context,
        value: time,
        sunrise:  Time(hour: 6, minute: 0),
        sunset:  Time(hour: 18, minute: 0),
        duskSpanInMinutes: 120,
        onChange: onChange,
        iosStylePicker: true,
        backgroundColor: AppColors.beige,
        cancelStyle: TextStyle(
          color: AppColors.primaryColor,
        ),
        okStyle: TextStyle(
          color: AppColors.primaryColor
        )
      ),
    );
  }
}
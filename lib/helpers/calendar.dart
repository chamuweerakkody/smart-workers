import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:smart_workers/utils/constants/app_colors.dart';

class Calendar {

  static Future<List<DateTime?>?> showCalendar(
    BuildContext context,
  ) async {

    return await showCalendarDatePicker2Dialog(
      context: context,
      config: CalendarDatePicker2WithActionButtonsConfig(
        firstDate: DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day),
        dayTextStyle: TextStyle(
          color: AppColors.primaryColor
        ),
        monthTextStyle: TextStyle(
          color: AppColors.primaryColor
        ),
        weekdayLabelTextStyle: TextStyle(
          color: AppColors.primaryColor
        ),
        yearTextStyle: TextStyle(
          color: AppColors.primaryColor
        ),
         cancelButtonTextStyle: TextStyle(
          color:  Color.fromARGB(255, 31, 30, 30)
         ),
         okButtonTextStyle: TextStyle(
          color: Color.fromARGB(255, 31, 30, 30)
         ),
         selectedDayHighlightColor: AppColors.primaryColor,
         
      ),
      dialogSize:  Size(325, 400),
      borderRadius: BorderRadius.circular(15),
      dialogBackgroundColor: AppColors.beige,
      

    );
  }
}
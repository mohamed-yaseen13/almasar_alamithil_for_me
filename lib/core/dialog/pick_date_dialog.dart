import 'package:flutter/material.dart';
import '../constants/constants.dart';
import '../helper_function/convert.dart';
import '../helper_function/helper_function.dart';

// TODO first make inital value and first date and fix this file and range
Future<String?> selectDate([String? date]) async {
  DateTime? selectedDate;
  if (date != null) {
    selectedDate = convertStringToDateTime(date);
  } else {
    selectedDate = DateTime.now();
  }

  DateTime? pickedDate = await showDatePicker(
    context: Constants.globalContext(),
    initialDate: selectedDate,
    firstDate: DateTime(2000),
    lastDate: DateTime(2100),
  );

  if (pickedDate == null) {
    return null;
  }
  return convertDateTimeToString(pickedDate);
}

Future<String?> pickDate() async {
  String? from = await selectDate(null);
  return from;
}

Future<String?> pickDateRange([String? date]) async {
  if (date == null) {
    String? from = await selectDate(null);
    if (from == null) {
      return null;
    } else {
      await delay(500);
      String? to = await selectDate(null);
      if (to == null) {
        return null;
      } else {
        return '$from $to';
      }
    }
  } else {
    String? from = await selectDate(date.split(' ').first);
    if (from == null) {
      return null;
    } else {
      await delay(500);
      String? to = await selectDate(date.split(' ').last);
      if (to == null) {
        return null;
      } else {
        return '$from $to';
      }
    }
  }
}

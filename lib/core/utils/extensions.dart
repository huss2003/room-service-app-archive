import 'package:flutter/material.dart';

extension StringUtils on String? {
  bool isValid({bool removeWhitespaces = false}) {
    String? s = this;
    if (s == null) {
      return false;
    }
    if (removeWhitespaces) {
      s = s.trim();
    }
    return s.isNotEmpty;
  }

  bool isValidEmail() {
    return isValid(removeWhitespaces: true) &&
        RegExp(
          r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
        ).hasMatch(this!);
  }

  bool isValidPhone() {
    return isValid(removeWhitespaces: true) && this!.length == 10;
  }
}

extension IntegerUtils on int? {
  bool isValidId() {
    return this != null && this! > 0;
  }
}

extension StringDateUtils on String? {
  DateTime? parseAsDate() {
    if (!isValid()) {
      return null;
    }
    return DateTime.tryParse(this!);
  }

  DateTime? parseCustomAsDate() {

    if(this == null || !isValid()) {
      return null;
    }
    // Split the date and time parts
    List<String> dateAndTime = this!.split(' ');

    // Split the date into day, month, and year
    List<String> dateParts = dateAndTime[0].split('/');

    // Split the time into hours, minutes, and seconds
    List<String> timeParts = dateAndTime[1].split(':');

    // Extract components and create a DateTime object
    int day = int.parse(dateParts[1]);
    int month = int.parse(dateParts[0]);
    int year = int.parse(dateParts[2]);
    int hour = int.parse(timeParts[0]);
    int minute = int.parse(timeParts[1]);
    int second = int.parse(timeParts[2].substring(0, 2)); // Remove "AM" or "PM"

    // Adjust the hour for AM/PM
    if (dateAndTime[2] == 'PM' && hour < 12) {
      hour += 12;
    } else if (dateAndTime[2] == 'AM' && hour == 12) {
      hour = 0;
    }

    // Create a DateTime object
    DateTime parsedDateTime = DateTime(year, month, day, hour, minute, second);

    return parsedDateTime;
  }
}

extension ContextExtensions on BuildContext {
  void showSnackBar(String message) {
    SnackBar snackBar = SnackBar(
      content: Text(message),
    );
    ScaffoldMessenger.of(this).showSnackBar(snackBar);
  }

  void hideKeyboard() {
    FocusScope.of(this).requestFocus(FocusNode());
  }
}

extension DateUtils on DateTime? {
  String formatDate({String? defaultValue}) {
    if (this != null) {
      return "${this!.day.toString().padLeft(2, "0")} ${this!.shortMonthName()}, ${this!.year}";
    }

    return defaultValue ?? "";
  }

  String formatDateTime({String? defaultValue}) {
    if (this != null) {
      return "${this!.day} ${this!.shortMonthName()} ${this!.year}, ${this!.hour.toString().padLeft(2, "0")}:${this!.minute.toString().padLeft(2, "0")}";
    }

    return defaultValue ?? "";
  }

  String monthName() {
    if (this == null) {
      return "";
    }

    List<String> _months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return _months[this!.month - 1];
  }

  String shortMonthName() {
    if (this == null) {
      return "";
    }

    List<String> _months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return _months[this!.month - 1];
  }
}

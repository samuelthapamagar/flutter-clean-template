import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class TextUtils {
  static List<TextInputFormatter> get textOnlyFormater => [
    FilteringTextInputFormatter(RegExp(r'[a-zA-Z ]'), allow: true),
  ];

  static List<TextInputFormatter> get numberOnlyFormater => [
    FilteringTextInputFormatter.digitsOnly,
  ];

  static List<TextInputFormatter> get decimalInputFormater => [
    FilteringTextInputFormatter.allow(RegExp("[0-9.]")),
  ];
  static List<TextInputFormatter> get singleDecimalInputFormater => [
    //- \d* — zero or more digits (0–9)
    //- \.? — an optional decimal point
    //- \d* — zero or more digits after the decimal
    FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
  ];

  ///formats a number in the Indian/Nepali grouping system (lakh, crore)
  ///e.g. 12345678.93 ---> 1,23,45,678.93
  static String formatNepaliNumber(num value, {int decimalPlaces = 2}) {
    final pattern = decimalPlaces > 0
        ? '#,##,##0.${'0' * decimalPlaces}'
        : '#,##,##0';
    return NumberFormat(pattern).format(value);
  }

  ///adds currency in between the sign and amount
  ///e.g. +12341.1234 ---> +Rs 12,341.12
  static String formatAmount(
    double amount, {
    String currency = 'Rs',
    int decimalPlaces = 2,
  }) {
    final isNegative = amount < 0;
    final abs = formatNepaliNumber(amount.abs(), decimalPlaces: decimalPlaces);
    return '${isNegative ? '-' : ''}$currency $abs';
  }
}

extension Capitalize on String {
  String capitalize({bool allWords = true}) {
    if (isEmpty) {
      return this;
    }
    if (allWords) {
      final List<String> words = split(' ');
      final List<String> capitalized = <String>[];
      for (var w in words) {
        capitalized.add(w.capitalize(allWords: false));
      }
      return capitalized.join(' ');
    } else {
      return substring(0, 1).toUpperCase() + substring(1).toLowerCase();
    }
  }
}

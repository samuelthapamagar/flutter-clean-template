import 'package:flutter/material.dart';
import 'package:flutter_clean_template/core/theme/app_colors.dart';

class SnackBarMessage {
  static void success(BuildContext context, {required String message}) {
    show(context, message: message, backgroundColor: AppColors.success);
  }

  static void show(
    BuildContext context, {
    required String message,
    Color? backgroundColor,
  }) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),
        content: Text(message, textAlign: TextAlign.center),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static void error(BuildContext context, {required String message}) {
    show(context, message: message, backgroundColor: AppColors.error);
  }
}

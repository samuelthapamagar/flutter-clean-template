import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_clean_template/core/router/app_router.dart';
import 'package:flutter_clean_template/core/theme/app_colors.dart';

class FlagWidget {
  static final FToast _fToast = FToast();

  static void _show(
    String message, {
    Color backgroundColor = Colors.black87,
    ToastGravity gravity = ToastGravity.BOTTOM,
    Duration duration = const Duration(seconds: 3),
  }) {
    _fToast.init(appRouter.navigatorKey.currentContext!);

    final toast = GestureDetector(
      onTap: _fToast.removeCustomToast,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Text(message, style: const TextStyle(color: Colors.white)),
      ),
    );
    _fToast.removeQueuedCustomToasts();
    _fToast.showToast(child: toast, gravity: gravity, toastDuration: duration);
  }

  static void show(String message) => _show(message);

  static void success(String message) =>
      _show(message, backgroundColor: AppColors.success);

  static void error(String message) =>
      _show(message, backgroundColor: AppColors.error);
}

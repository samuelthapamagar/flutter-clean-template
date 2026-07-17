import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_clean_template/core/theme/app_colors.dart';
import 'package:loading_overlay/loading_overlay.dart';

class AppLoadingOverlay extends StatelessWidget {
  const AppLoadingOverlay({
    required this.isLoading,
    required this.child,
    this.progressIndicator,
    this.color,
    super.key,
  });

  final bool isLoading;
  final Widget child;
  final Widget? progressIndicator;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: isLoading,
      progressIndicator:
          progressIndicator ?? SpinKitCircle(color: AppColors.primaryDark),
      color: color,
      child: child,
    );
  }
}

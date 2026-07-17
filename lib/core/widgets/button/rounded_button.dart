import 'package:flutter/material.dart';
import 'package:flutter_clean_template/core/theme/app_colors.dart';

class RoundedButton extends StatelessWidget {
  const RoundedButton({
    this.onPressed,
    required this.child,
    this.height = 40,
    this.width = 40,

    super.key,
  });
  final void Function()? onPressed;
  final Widget child;

  final double height;
  final double width;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(40, 40),
        backgroundColor: AppColors.white,
        shape: CircleBorder(),
        shadowColor: AppColors.shadow,
      ),
      onPressed: () => onPressed?.call(),
      child: child,
    );
  }
}

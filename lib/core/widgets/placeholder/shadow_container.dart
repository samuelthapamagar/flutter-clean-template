import 'package:flutter/material.dart';
import 'package:flutter_clean_template/core/theme/app_colors.dart';

class ShadowContainer extends StatelessWidget {
  const ShadowContainer({
    this.height,
    this.width,
    this.color,
    this.padding,
    this.margin,
    this.child,
    this.decoration,
    this.border,
    super.key,
  });

  final double? height, width;
  final Color? color;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Widget? child;
  final Decoration? decoration;
  final BoxBorder? border;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      padding: padding,
      margin: margin,
      decoration:
          decoration ??
          BoxDecoration(
            color: color ?? AppColors.white,
            borderRadius: BorderRadius.circular(12),
            border: border,
            boxShadow: const [
              BoxShadow(
                offset: Offset(3, 3),
                blurRadius: 5,
                color: AppColors.shadow,
              ),
              BoxShadow(
                offset: Offset(-0.5, -0.5),
                blurRadius: 2,
                color: AppColors.shadow,
              ),
            ],
          ),
      child: child,
    );
  }
}

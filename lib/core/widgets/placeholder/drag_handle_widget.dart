import 'package:flutter/material.dart';
import 'package:flutter_clean_template/core/theme/app_colors.dart';

class DragHandleWidget extends StatelessWidget {
  const DragHandleWidget({
    this.height = 5,
    this.width = 36,
    this.color,
    super.key,
  });

  final double height;
  final double width;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color ?? AppColors.textGrey2,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}

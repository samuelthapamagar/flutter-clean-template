import 'package:flutter/material.dart';
import 'package:flutter_clean_template/core/theme/app_colors.dart';

class PrimaryButton extends StatefulWidget {
  final Function? onTap;
  final String? label;
  final double? width;
  final Color? color;
  final Color? textColor;
  final Color? disabledColor;
  final Color? focusColor;
  final Color? hoverColor;
  final Color? splashColor;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final TextStyle? textStyle;
  final ShapeBorder? shapeBorder;
  final Widget? child;
  final double? elevation;
  final double height;
  final bool enabled;
  final bool? enableScaleAnimation;
  final Color? disabledTextColor;
  final double? hoverElevation;
  final double? focusElevation;
  final double? highlightElevation;
  final double? borderRadius;

  const PrimaryButton({
    this.onTap,
    this.label,
    this.width = double.infinity,
    this.color,
    this.textColor = AppColors.white,
    this.padding,
    this.margin,
    this.textStyle,
    this.shapeBorder,
    this.child,
    this.elevation,
    this.enabled = true,
    this.height = 50,
    this.disabledColor,
    this.focusColor,
    this.hoverColor,
    this.splashColor,
    this.enableScaleAnimation,
    this.disabledTextColor,
    this.hoverElevation,
    this.focusElevation,
    this.highlightElevation,
    this.borderRadius,
    super.key,
  });

  @override
  _AppButtonState createState() => _AppButtonState();
}

class _AppButtonState extends State<PrimaryButton>
    with SingleTickerProviderStateMixin {
  double _scale = 1.0;
  AnimationController? _controller;
  int lastTimeClicked = 0;
  @override
  void initState() {
    if (true) {
      _controller =
          AnimationController(
            vsync: this,
            duration: Duration(milliseconds: 50),
            lowerBound: 0.0,
            upperBound: 0.02,
          )..addListener(() {
            setState(() {});
          });
    }
    super.initState();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_controller != null && widget.enabled && widget.onTap != null) {
      _scale = 1 - _controller!.value;
    }

    if (true && isElevationEnabled) {
      return Listener(
        onPointerDown: (details) {
          _controller?.forward();
        },
        onPointerUp: (details) {
          _controller?.reverse();
        },
        child: Transform.scale(scale: _scale, child: buildButton()),
      );
    } else {
      return buildButton();
    }
  }

  Widget buildButton() {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: widget.margin ?? EdgeInsets.zero,
      child: MaterialButton(
        minWidth: widget.width,
        padding: widget.padding,
        onPressed: (widget.enabled && widget.onTap != null)
            ? () {
                final now = DateTime.now().millisecondsSinceEpoch;
                if (now - lastTimeClicked < 500) {
                  return;
                }
                lastTimeClicked = now;
                widget.onTap!();
              }
            : () {},
        color: widget.color ?? AppColors.primaryDark,
        shape:
            widget.shapeBorder ??
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius ?? 999),
            ),
        animationDuration: Duration(milliseconds: 300),
        height: widget.height,
        highlightColor: Colors.transparent,
        disabledColor: widget.disabledColor,
        focusColor: widget.focusColor,
        hoverColor: widget.hoverColor,
        splashColor: widget.splashColor ?? Colors.transparent,
        disabledTextColor: widget.disabledTextColor,
        elevation: widget.elevation ?? 0,
        hoverElevation: 0,
        focusElevation: 0,
        highlightElevation: 0,
        child:
            widget.child ??
            Text(
              widget.label ?? '',
              style:
                  widget.textStyle ??
                  textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: widget.textColor ?? AppColors.textWhite,
                  ),
            ),
      ),
    );
  }

  bool get isElevationEnabled {
    return widget.elevation != 0 &&
        widget.highlightElevation != 0 &&
        widget.hoverElevation != 0;
  }
}

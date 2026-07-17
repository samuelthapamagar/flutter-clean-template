import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_clean_template/core/theme/app_colors.dart';

class SecondaryTextField extends StatefulWidget {
  const SecondaryTextField({
    this.hintText,
    this.controller,
    this.validator,
    this.onChanged,
    this.onTap,
    this.maxLines = 1,
    this.maxLength,
    this.hintStyle,
    this.suffixIcon,
    this.prefixIcon,
    this.keyboardType,
    this.inputFormatters,
    this.readOnly = false,
    this.enabled,
    this.canRequestFocus = true,
    this.focusNode,
    this.contentPadding,
    this.isPassword = false,
    this.backgroundColor,
    this.border,
    this.enabledBorder,
    this.disabledBorder,
    this.focusedBorder,
    this.errorBorder,
    this.focusedErrorBorder,
    this.height,
    super.key,
  });

  final String? hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  final int? maxLines;
  final int? maxLength;
  final TextStyle? hintStyle;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final bool readOnly;
  final bool? enabled;
  final bool canRequestFocus;
  final FocusNode? focusNode;
  final EdgeInsetsGeometry? contentPadding;
  final bool isPassword;
  final Color? backgroundColor;
  final InputBorder? border;
  final InputBorder? enabledBorder;
  final InputBorder? disabledBorder;
  final InputBorder? focusedBorder;
  final InputBorder? errorBorder;
  final InputBorder? focusedErrorBorder;
  final double? height;

  @override
  State<SecondaryTextField> createState() => _SecondaryTextFieldState();
}

class _SecondaryTextFieldState extends State<SecondaryTextField> {
  bool _hidePassword = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLength: widget.maxLength,
      maxLines: widget.maxLines,
      controller: widget.controller,
      validator: widget.validator,
      obscureText: widget.isPassword ? _hidePassword : false,
      keyboardType: widget.keyboardType,
      readOnly: widget.readOnly,
      enabled: widget.enabled,
      canRequestFocus: widget.canRequestFocus,
      focusNode: widget.focusNode,
      inputFormatters: widget.inputFormatters,
      onTap: widget.onTap,
      onTapOutside: (_) => FocusScope.of(context).unfocus(),
      onChanged: widget.onChanged,
      cursorHeight: 16,
      decoration: InputDecoration(
        // constraints: BoxConstraints(maxHeight: 37),
        prefixIcon: widget.prefixIcon,
        contentPadding:
            widget.contentPadding ?? const EdgeInsets.fromLTRB(12, 0, 12, 0),
        hintText: widget.hintText,
        hintStyle:
            widget.hintStyle ??
            Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppColors.textGrey),
        suffixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        suffixIcon: widget.isPassword
            ? GestureDetector(
                onTap: () => setState(() => _hidePassword = !_hidePassword),
                child: Icon(
                  _hidePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: AppColors.black,
                ),
              )
            : widget.suffixIcon,
        border:
            widget.border ??
            OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.dividerColor),
              borderRadius: BorderRadius.circular(10),
            ),
        enabledBorder:
            widget.enabledBorder ??
            OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.dividerColor),
              borderRadius: BorderRadius.circular(10),
            ),
        disabledBorder: widget.disabledBorder ?? InputBorder.none,
        focusedBorder:
            widget.focusedBorder ??
            OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.dividerColor),
              borderRadius: BorderRadius.circular(10),
            ),
        errorBorder:
            widget.errorBorder ??
            OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.error),
              borderRadius: BorderRadius.circular(10),
            ),
        focusedErrorBorder: widget.focusedErrorBorder ?? InputBorder.none,
      ),
    );
  }
}

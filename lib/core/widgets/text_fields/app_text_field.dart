import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_clean_template/core/theme/app_colors.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    this.hintText,
    this.title,
    this.titleStyle,
    this.isPassword = false,
    this.decoration,
    this.validator,
    this.onChanged,
    this.controller,
    this.autovalidateMode,
    this.maxLines = 1,
    this.hintStyle,
    this.maxLength,
    this.showCounter = false,
    this.suffixIcon,
    this.keyboardType,
    this.readOnly = false,
    this.enabled,
    this.canRequestFocus = true,
    this.focusNode,
    this.onTap,
    this.inputFormatters,
    this.contentPadding = EdgeInsets.zero,
    this.textStyle,
    super.key,
  });
  final String? title;
  final TextStyle? titleStyle;
  final String? hintText;
  final bool isPassword;
  final InputDecoration? decoration;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final TextEditingController? controller;
  final AutovalidateMode? autovalidateMode;
  final int? maxLines;
  final TextStyle? hintStyle;
  final int? maxLength;
  final bool showCounter;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final bool readOnly;
  final bool? enabled;
  final bool canRequestFocus;
  final FocusNode? focusNode;
  final void Function()? onTap;
  final List<TextInputFormatter>? inputFormatters;
  final EdgeInsetsGeometry contentPadding;
  final TextStyle? textStyle;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool _hidePassword = true;
  bool errorOccurred = false;
  String? errorMessage;
  late FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    setState(() => _isFocused = _focusNode.hasFocus);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    if (widget.focusNode == null) _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        //main text field
        Container(
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: errorOccurred
                  ? AppColors.error
                  : _isFocused
                  ? AppColors.primaryDark
                  : Colors.transparent,
            ),
          ),
          padding: EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.title != null) ...[
                Text(
                  widget.title!,
                  style:
                      widget.titleStyle ??
                      textTheme.labelMedium?.copyWith(
                        color: AppColors.primaryDark,
                      ),
                ),
                5.verticalSpace,
              ],
              TextFormField(
                style:
                    widget.textStyle ??
                    textTheme.bodyLarge?.copyWith(fontSize: 16),
                maxLength: widget.maxLength,
                maxLines: widget.maxLines,
                controller: widget.controller,
                obscureText: widget.isPassword ? _hidePassword : false,
                validator: (val) {
                  errorMessage = widget.validator?.call(val);
                  final hasError =
                      errorMessage != null && errorMessage!.isNotEmpty;
                  if (hasError != errorOccurred) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (mounted) setState(() => errorOccurred = hasError);
                    });
                  }
                  return errorMessage;
                },
                // autovalidateMode: widget.autovalidateMode,
                autovalidateMode:
                    widget.autovalidateMode ??
                    AutovalidateMode.onUserInteractionIfError,
                keyboardType: widget.keyboardType,
                readOnly: widget.readOnly,
                enabled: widget.enabled,
                canRequestFocus: widget.canRequestFocus,
                focusNode: _focusNode,
                inputFormatters: widget.inputFormatters,
                errorBuilder: (_, _) {
                  return SizedBox.shrink();
                },

                onTapOutside: (_) {
                  FocusScope.of(context).unfocus();
                },
                onChanged: widget.onChanged,
                decoration:
                    widget.decoration ??
                    InputDecoration(
                      contentPadding: widget.contentPadding,
                      hintText: widget.hintText,
                      hintStyle:
                          widget.hintStyle ??
                          textTheme.bodyLarge?.copyWith(
                            fontSize: 16,
                            color: AppColors.textGrey,
                          ),
                      //to center the hint text when the suffix icon is given
                      suffixIconConstraints: BoxConstraints(
                        minWidth: 0,
                        minHeight: 0,
                      ),
                      suffixIcon: widget.isPassword
                          ? GestureDetector(
                              onTap: () {
                                setState(() => _hidePassword = !_hidePassword);
                              },
                              child: Icon(
                                _hidePassword
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                color: AppColors.black,
                              ),
                            )
                          : widget.suffixIcon,
                      enabledBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                    ),
              ),
            ],
          ),
        ),

        if (errorOccurred)
          Container(
                margin: EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: AppColors.error.withAlpha(20),
                  borderRadius: BorderRadius.circular(6),
                ),
                padding: EdgeInsets.all(6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(Icons.info_outline, size: 14, color: AppColors.error),
                    4.horizontalSpace,
                    Text(
                      errorMessage ?? 'Something went wrong',
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppColors.error,
                      ),
                    ),
                  ],
                ),
              )
              .animate(target: errorOccurred ? 1 : 0)
              .slideY(
                begin: -0.2,
                end: 0,
                duration: 200.ms,
                curve: Curves.easeOutCubic,
              )
              .fadeIn(duration: 300.ms, curve: Curves.easeIn)
              .scaleY(
                begin: 0,
                end: 1,
                alignment: Alignment.topCenter,
                duration: 200.ms,
                curve: Curves.easeInOut,
              ),
      ],
    );
  }
}

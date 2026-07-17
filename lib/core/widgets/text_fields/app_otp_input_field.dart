import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_clean_template/core/theme/app_colors.dart';
import 'package:pinput/pinput.dart';

class AppOtpInputField extends StatefulWidget {
  const AppOtpInputField({
    super.key,
    required this.pinController,
    this.validator,
    this.title,
  });

  final TextEditingController pinController;
  final String? Function(String?)? validator;
  final String? title;

  @override
  State<AppOtpInputField> createState() => _AppOtpInputFieldState();
}

class _AppOtpInputFieldState extends State<AppOtpInputField> {
  bool errorOccurred = false;
  String? errorMessage;

  @override
  void dispose() {
    if (mounted) {
      widget.pinController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final size = MediaQuery.of(context).size;
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: errorOccurred ? AppColors.error : Colors.transparent,
            ),
          ),
          padding: EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.title != null) ...[
                Text(
                  widget.title!,
                  style: textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                5.verticalSpace,
              ],
              Pinput(
                length: 6,
                controller: widget.pinController,
                isCursorAnimationEnabled: false,
                validator: (value) {
                  errorMessage = widget.validator?.call(value);
                  final hasError =
                      errorMessage != null && errorMessage!.isNotEmpty;
                  if (hasError != errorOccurred) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (mounted) setState(() => errorOccurred = hasError);
                    });
                  }
                  return errorMessage;
                },
                errorBuilder: (errorText, pin) => SizedBox.shrink(),
                cursor: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: 56,
                      height: 1,
                      decoration: BoxDecoration(
                        color: AppColors.primaryDark,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ],
                ),

                defaultPinTheme: PinTheme(
                  padding: EdgeInsets.zero,
                  margin: EdgeInsets.zero,
                  height: 50,
                  width: size.width,
                  textStyle: textTheme.titleMedium,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Theme.of(context).colorScheme.outline,
                      ),
                    ),
                  ),
                ),
                submittedPinTheme: PinTheme(
                  padding: EdgeInsets.zero,
                  margin: EdgeInsets.zero,
                  height: 50,
                  width: size.width,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (errorOccurred)
          Container(
                width: double.infinity,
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
                    Expanded(
                      child: Text(
                        errorMessage ?? 'Something went wrong',
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppColors.error,
                        ),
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

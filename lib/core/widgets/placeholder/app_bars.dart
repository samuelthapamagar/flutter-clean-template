import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_clean_template/core/theme/app_colors.dart';

class PrimaryAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PrimaryAppBar({
    this.titleText = '',
    this.showBackButton = true,
    this.actions,
    this.centerTile = true,
    this.backgroundColor,
    this.title,
    this.scrolledUnderElevation = 0,
    this.leading,
    this.margin = 0,
    this.elevation,
    this.leadingWidth,
    this.actionsPadding,
    this.bottom,
    super.key,
  });

  final String titleText;
  final bool showBackButton;
  final List<Widget>? actions;
  final bool centerTile;
  final Widget? title;
  final Color? backgroundColor;
  final double scrolledUnderElevation;
  final Widget? leading;
  final double? leadingWidth;
  final double margin;
  final double? elevation;
  final EdgeInsetsGeometry? actionsPadding;
  final PreferredSizeWidget? bottom;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: scrolledUnderElevation,
      leadingWidth: leadingWidth,
      backgroundColor: backgroundColor,
      elevation: elevation,
      actionsPadding: actionsPadding,
      title:
          title ??
          Text(
            titleText,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: AppColors.primaryDark),
          ),

      //if there is no route below the stack the back button will not show even if it is set to true
      // automaticallyImplyLeading: showBackButton
      //     ? context.router.canPop()
      //     : false,
      actions: actions,
      centerTitle: centerTile,
      //1st priority is for the leading widget, then show back button only if can be pop, otherwise the back button will not be shown if cannot be pop, even if show back button is true
      leading:
          leading ??
          (showBackButton && context.router.canPop()
              ? GestureDetector(
                  onTap: () => context.router.maybePop(),
                  child: Icon(Icons.arrow_back_ios_outlined, size: 16),
                )
              : null),
      bottom: bottom,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

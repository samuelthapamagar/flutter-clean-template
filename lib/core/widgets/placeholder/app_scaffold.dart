import 'package:flutter/material.dart';
import 'package:flutter_clean_template/core/constants/app_constants.dart';
import 'package:flutter_clean_template/core/widgets/placeholder/app_bars.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({
    this.appBarTitle,
    this.padding,
    this.appBar,
    this.body,
    this.drawer,
    this.onDrawerChanged,
    this.onEndDrawerChanged,
    this.endDrawer,
    this.bottomNavigationBar,
    this.bottomSheet,
    this.backgroundColor,
    this.resizeToAvoidBottomInset,
    this.primary = true,
    this.floatingActionButton,
    this.floatingActionButtonAnimator,
    this.floatingActionButtonLocation,
    super.key,
  });

  final String? appBarTitle;
  final EdgeInsets? padding;
  final PreferredSizeWidget? appBar;
  final Widget? body;
  final Widget? drawer;
  final void Function(bool)? onDrawerChanged;
  final Widget? endDrawer;
  final void Function(bool)? onEndDrawerChanged;
  final Widget? bottomNavigationBar;
  final Widget? bottomSheet;
  final Color? backgroundColor;
  final bool? resizeToAvoidBottomInset;
  final bool primary;
  final Widget? floatingActionButton;
  final FloatingActionButtonAnimator? floatingActionButtonAnimator;
  final FloatingActionButtonLocation? floatingActionButtonLocation;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // extendBodyBehindAppBar: true,
      appBar:
          appBar ??
          (appBarTitle != null ? PrimaryAppBar(titleText: appBarTitle!) : null),
      body: SafeArea(
        child: Padding(
          padding:
              padding ??
              EdgeInsets.only(
                left: AppConstants.scaffoldLeftPadding,
                right: AppConstants.scaffoldRightPadding,
                // bottom: AppConstants.scaffoldBottomPadding,
              ),
          child: body,
        ),
      ),
      drawer: drawer,
      floatingActionButton: floatingActionButton,
      floatingActionButtonAnimator: floatingActionButtonAnimator,
      floatingActionButtonLocation: floatingActionButtonLocation,
      onDrawerChanged: onDrawerChanged,
      onEndDrawerChanged: onEndDrawerChanged,
      bottomNavigationBar: bottomNavigationBar,
      bottomSheet: bottomSheet,
      backgroundColor: backgroundColor,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      primary: primary,
    );
  }
}

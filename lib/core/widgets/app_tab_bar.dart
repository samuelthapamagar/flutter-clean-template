import 'package:flutter/material.dart';
import 'package:flutter_clean_template/core/theme/app_colors.dart';

class AppTabBar<T> extends StatefulWidget {
  const AppTabBar({
    required this.tabController,
    required this.tabItems,
    required this.tabBuilder,
    this.margin = const EdgeInsets.all(0),
    this.onFocusChange,
    this.onTap,
    this.onHover,
    this.tabAlignment = TabAlignment.start,
    this.isScrollable = false,
    this.dividerHeight = 0,
    this.indicator,
    this.labelColor,
    this.unselectedLabelColor,
    this.labelStyle,
    this.unselectedLabelStyle,
    this.labelPadding,
    super.key,
  });

  final TabController tabController;
  final List<T> tabItems;
  final EdgeInsets margin;
  final Widget Function(T tab) tabBuilder;
  final void Function(int)? onTap;
  final void Function(bool, int)? onFocusChange;
  final void Function(bool, int)? onHover;
  final TabAlignment tabAlignment;
  final bool isScrollable;
  final double dividerHeight;
  final Decoration? indicator;
  final Color? labelColor;
  final Color? unselectedLabelColor;
  final TextStyle? labelStyle;
  final TextStyle? unselectedLabelStyle;
  final EdgeInsets? labelPadding;

  @override
  State<AppTabBar<T>> createState() => _AppTabBarState<T>();
}

class _AppTabBarState<T> extends State<AppTabBar<T>> {
  int _currentIndex = 0;

  @override
  void initState() {
    init();
    super.initState();
  }

  void init() {
    widget.tabController.addListener(() {
      _handleTabChange();
    });
  }

  void _handleTabChange() {
    if (widget.tabController.previousIndex != widget.tabController.index) {
      _currentIndex = widget.tabController.index;
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return TabBar(
      controller: widget.tabController,
      isScrollable: widget.isScrollable,
      indicator:
          widget.indicator ??
          UnderlineTabIndicator(
            borderSide: BorderSide(width: 2, color: AppColors.primaryDark),
            insets: EdgeInsets.zero,
          ),
      tabAlignment: widget.tabAlignment,
      indicatorColor: AppColors.black,
      indicatorSize: TabBarIndicatorSize.label,
      padding: widget.margin,
      labelPadding: widget.labelPadding,
      indicatorAnimation: TabIndicatorAnimation.elastic,
      splashFactory: NoSplash.splashFactory,
      dividerHeight: widget.dividerHeight,
      dividerColor: Theme.of(context).colorScheme.outline,
      labelColor: widget.labelColor ?? AppColors.text,
      unselectedLabelColor: widget.unselectedLabelColor ?? AppColors.textGrey,
      labelStyle: widget.labelStyle ?? textTheme.titleSmall,
      unselectedLabelStyle:
          widget.unselectedLabelStyle ?? textTheme.titleSmall,
      overlayColor: WidgetStatePropertyAll(Colors.transparent),
      onTap: widget.onTap,
      onFocusChange: widget.onFocusChange,
      onHover: widget.onHover,
      tabs: [...widget.tabItems.map((tab) => widget.tabBuilder(tab))],
    );
  }
}

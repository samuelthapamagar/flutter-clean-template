import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class CustomPopUpMenuWidget<T> extends StatefulWidget {
  const CustomPopUpMenuWidget({
    required this.menuItems,
    this.builder,
    this.onSelected,
    this.onOpened,
    this.onCanceled,
    this.initialValue,
    super.key,
    required this.menuItemBuilder,
    this.decoration,
    this.suffixIcon,
    this.borderRadius,
    this.padding = EdgeInsets.zero,
    this.menuBackgroundColor,
    this.menuBorder,
    this.offset = Offset.zero,
    this.enabled = true,
    this.popupMenuPosition = PopupMenuPosition.under,
    this.splashColor,
    this.width,
    this.tooltip,
    this.suffixIconColor,
    this.highlightSelected = false,
    this.borderColor,
    this.constraints,
    this.itemHeight = kMinInteractiveDimension,
  });

  final List<T> menuItems;
  final void Function(T)? onSelected;
  final Widget? Function(BuildContext context, T item)? builder;
  final Widget Function(BuildContext, T, int) menuItemBuilder;
  final T? initialValue;
  final BoxDecoration? decoration;
  final Widget? suffixIcon;
  final BorderRadius? borderRadius;
  final EdgeInsets padding;
  final Color? menuBackgroundColor;
  final ShapeBorder? menuBorder;
  final Offset offset;
  final bool enabled;
  final PopupMenuPosition popupMenuPosition;
  final Color? splashColor;
  final double? width;
  final void Function()? onOpened;
  final void Function()? onCanceled;
  final String? tooltip;
  final Color? suffixIconColor;
  final bool highlightSelected;
  final Color? borderColor;
  final BoxConstraints? constraints;
  final double itemHeight;

  @override
  State<CustomPopUpMenuWidget<T>> createState() =>
      _CustomPopUpMenuWidgetState<T>();
}

class _CustomPopUpMenuWidgetState<T> extends State<CustomPopUpMenuWidget<T>> {
  T? _selectedValue;
  bool _isOpened = false;
  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(splashColor: widget.splashColor),
      child: PopupMenuButton<T>(
        shadowColor: Colors.transparent,
        constraints: widget.constraints,
        color:
            widget.menuBackgroundColor ?? Theme.of(context).colorScheme.surface,
        position: widget.popupMenuPosition,
        enabled: widget.enabled,
        shape:
            widget.menuBorder ??
            RoundedRectangleBorder(
              side: BorderSide(color: AppColors.border),
              borderRadius: BorderRadius.circular(8),
            ),
        borderRadius: widget.borderRadius ?? BorderRadius.circular(4),
        tooltip: widget.tooltip,
        offset: widget.offset,
        initialValue: widget.highlightSelected
            ? _selectedValue ?? widget.initialValue
            : null,
        onOpened: () {
          setState(() => _isOpened = true);
          widget.onOpened != null ? widget.onOpened!() : null;
        },
        onCanceled: () {
          setState(() => _isOpened = false);
          widget.onCanceled?.call();
        },
        onSelected: (T value) {
          setState(() {
            _selectedValue = value;
            _isOpened = false;
          });
          widget.onSelected?.call(value);
        },
        itemBuilder: (context) => widget.menuItems.map((item) {
          int i = widget.menuItems.indexOf(item);
          return PopupMenuItem<T>(
            height: widget.itemHeight,
            value: item,

            child: widget.menuItemBuilder(context, item, i),
          );
        }).toList(),
        child: Container(
          width: widget.width,
          padding: widget.padding,
          decoration:
              widget.decoration ??
              BoxDecoration(
                borderRadius: widget.borderRadius ?? BorderRadius.circular(8),
                border: Border.all(
                  color: widget.borderColor ?? Colors.transparent,
                ),
              ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.builder != null)
                widget.builder!(
                      context,
                      _selectedValue ??
                          widget.initialValue ??
                          widget.menuItems[0],
                    ) ??
                    SizedBox(),
              widget.suffixIcon ??
                  Icon(
                    _isOpened
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color:
                        widget.suffixIconColor ??
                        Theme.of(context).iconTheme.color,
                  ),
            ],
          ),
        ),
      ),
    );
  }
}

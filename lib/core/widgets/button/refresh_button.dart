import 'package:flutter/material.dart';

import '../../utils/app_imports.dart';

class RefreshButton extends StatelessWidget {
  const RefreshButton({this.onRefresh, this.label = 'Refresh', super.key});

  final void Function()? onRefresh;
  final String label;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onRefresh,
      icon: const Icon(Icons.refresh, size: 16),
      label: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.labelMedium?.copyWith(color: AppColors.primaryDark),
      ),
    );
  }
}

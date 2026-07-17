import 'dart:io';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_template/core/utils/app_imports.dart';
import 'package:flutter_clean_template/features/dashboard/presentation/cubits/app_bar_title_cubit.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void dispose() {
    if (context.mounted) context.read<AppBarTitleCubit>().reset();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('This is homepage'));
  }
}

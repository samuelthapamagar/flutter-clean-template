import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_template/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_clean_template/features/dashboard/presentation/cubits/app_bar_title_cubit.dart';
import 'package:flutter_clean_template/features/dashboard/presentation/cubits/nav_bar_cubit.dart';
import 'package:flutter_clean_template/injectable/injectable.dart';

class MultipleBlocProviderWidget extends StatelessWidget {
  const MultipleBlocProviderWidget({required this.child, super.key});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(providers: allBlocs(), child: child);
  }

  List<BlocProvider> allBlocs() {
    return [
      BlocProvider<NavBarCubit>(create: (_) => getIt<NavBarCubit>()),
      BlocProvider<AppBarTitleCubit>(create: (_) => getIt<AppBarTitleCubit>()),

      BlocProvider<AuthCubit>(create: (_) => getIt<AuthCubit>()),
    ];
  }
}

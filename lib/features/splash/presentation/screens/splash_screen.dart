import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_template/features/splash/domain/usecases/fetch_start_up_data.dart';
import 'package:flutter_clean_template/features/splash/presentation/cubit/startup_cubit.dart';
import 'package:flutter_clean_template/features/splash/presentation/widgets/splash_body.dart';
import 'package:flutter_clean_template/injectable/injectable.dart';

@RoutePage()
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          StartUpCubit(interactor: getIt<FetchStartupDataInteractor>())
            ..fetchData(),
      child: const SplashBody(),
    );
  }
}

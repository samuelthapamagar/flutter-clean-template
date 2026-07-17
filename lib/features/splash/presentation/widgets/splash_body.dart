import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_template/core/constants/app_icons.dart';
import 'package:flutter_clean_template/core/utils/enums/loading_state.dart';
import 'package:flutter_clean_template/core/router/app_router.dart';
import 'package:flutter_clean_template/features/splash/presentation/cubit/startup_cubit.dart';
import 'package:flutter_clean_template/features/splash/presentation/cubit/startup_state.dart';

class SplashBody extends StatelessWidget {
  const SplashBody({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: BlocListener<StartUpCubit, StartupState>(
        listener: (context, state) {
          if (state.status == LoadingStatus.success && state.data != null) {
            if (state.data!.isLoggedIn) {
              context.router.replaceAll([DashboardRoute()]);
            } else {
              context.router.replaceAll([LoginRoute()]);
            }
          }
        },
        child: SizedBox(
          width: width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(AppIcons.appLogo, height: 100)
                  .animate(
                    onPlay: (controller) => controller.repeat(reverse: true),
                  )
                  .scale(
                    begin: const Offset(1, 1),
                    end: const Offset(1.1, 1.1),
                    duration: Duration(milliseconds: 1200),
                  )
                  .then()
                  .scale(
                    begin: Offset(1.1, 1.1),
                    end: Offset(1, 1),
                    duration: Duration(milliseconds: 1200),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:auto_route/auto_route.dart';
import 'package:flutter_clean_template/features/auth/presentation/screens/login_screen.dart';
import 'package:flutter_clean_template/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:flutter_clean_template/features/home/presentation/screens/home_screen.dart';
import 'package:flutter_clean_template/features/splash/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/onboarding_screen.dart';

part 'app_router.gr.dart';

final appRouter = AppRouter();

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, path: '/splash', initial: true),
    AutoRoute(page: LoginRoute.page, path: '/login'),
    AutoRoute(page: DashboardRoute.page, path: '/dashboard'),
    AutoRoute(page: HomeRoute.page, path: '/home'),
  ];
}

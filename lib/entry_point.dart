import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_clean_template/core/api_helpers/api_helper.dart';
import 'package:flutter_clean_template/core/bloc/multiple_bloc_provider.dart';
import 'package:flutter_clean_template/core/constants/locale_keys.dart';
import 'package:flutter_clean_template/core/database/database_service.dart';
import 'package:flutter_clean_template/core/router/app_router.dart';
import 'package:flutter_clean_template/core/theme/app_themes.dart';
import 'package:flutter_clean_template/core/utils/enums/app_environment.dart';
import 'package:flutter_clean_template/core/wrapper/localization_wrapper.dart';
import 'package:flutter_clean_template/injectable/injectable.dart';

class EntryPoint {
  String getEnvFile(EnvironmentType envType) {
    return envType == EnvironmentType.development ? '.env.dev' : '.env.prod';
  }

  Future<void> initializeApp({required EnvironmentType envType}) async {
    WidgetsFlutterBinding.ensureInitialized();

    // //set orientation
    // await SystemChrome.setPreferredOrientations([
    //   DeviceOrientation.portraitUp,
    //   DeviceOrientation.portraitDown,
    // ]);

    //initialize .env files
    await dotenv.load(fileName: getEnvFile(envType));

    //Initialize dependency injection
    await configureDependencies();

    //Initialize localization
    await EasyLocalization.ensureInitialized();

    await ScreenUtil.ensureScreenSize();

    //initialize before ApiHelper because api helper uses database services.
    await DatabaseService.init();

    //Initialize api service
    ApiHelper.initialize();

    runApp(const LocalizationWrapper(child: MyApp()));
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultipleBlocProviderWidget(
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: LocaleKeys.appName.tr(),
            theme: AppThemes.lightThemeData,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            routerConfig: appRouter.config(),
            builder: FToastBuilder(),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    DatabaseService.dispose();
    super.dispose();
  }
}

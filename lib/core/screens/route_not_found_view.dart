import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_clean_template/core/constants/app_images.dart';
import 'package:flutter_clean_template/core/constants/locale_keys.dart';
import 'package:flutter_clean_template/core/widgets/placeholder/no_data_available.dart';

class RouteNotFoundView extends StatelessWidget {
  const RouteNotFoundView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: NoDataAvailable(
        image: AppImages.notFound,
        message: LocaleKeys.routeNotFound.tr(),
      ),
    );
  }
}

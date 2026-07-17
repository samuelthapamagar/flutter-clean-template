import 'package:flutter_clean_template/core/utils/enums/app_environment.dart';
import 'package:flutter_clean_template/entry_point.dart';

void main() async {
  await EntryPoint().initializeApp(envType: EnvironmentType.production);
}

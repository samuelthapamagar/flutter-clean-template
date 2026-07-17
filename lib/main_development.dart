import 'package:flutter_clean_template/entry_point.dart';

import 'core/utils/enums/app_environment.dart';

void main() async {
  await EntryPoint().initializeApp(envType: EnvironmentType.development);
}

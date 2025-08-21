import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'features/home/home_provider.dart';
import 'features/onboarding/login_register_provider.dart';

var loginRegisterProvider = ChangeNotifierProvider.autoDispose(
  (ref) => LoginRegisterProvider(),
);

var homeProvider = ChangeNotifierProvider.autoDispose((ref) => HomeProvider());

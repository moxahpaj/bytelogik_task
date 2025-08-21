import 'package:bytelogik/features/onboarding/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_routes.dart';
import 'core/services/shared_preference_service.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  ScreenUtil.ensureScreenSize();
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await Prefs().init();
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: false,
      splitScreenMode: true,
      enableScaleWH: () => true,
      enableScaleText: () => false,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'First Method',
          home: MediaQuery(
            child: child!,
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(1.0)),
          ),
        );
      },
      child: MaterialApp(
        title: 'spayci',
        debugShowCheckedModeBanner: false,
        supportedLocales: [Locale('en'), Locale('ta'), Locale('es')],
        initialRoute: '/',
        home: SplashScreen(),
        navigatorKey: navigatorKey,
        onGenerateRoute: AppRoutes.onGenerateRoute,
      ),
    );
    ;
  }
}

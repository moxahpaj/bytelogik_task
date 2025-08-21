import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../app_routes.dart';
import '../../core/services/shared_preference_service.dart';
import '../../main.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((callback) {
      checkLoggedIn();
    });
  }

  checkLoggedIn() async {
    if (Prefs().getString(Prefs.email) != null) {
      final users = await Prefs().getStoredUsers();
      Map<String, String>? user = users.firstWhere(
        (user) => user['email'] == Prefs().getString(Prefs.email),
      );
      Future.delayed(Duration(milliseconds: 600), () {
        navigatorKey.currentState?.pushNamed(
          AppRoutes.home,
          arguments: user['name'],
        );
      });
    } else {
      navigatorKey.currentState?.pushNamed(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Text(
            'Bytelogik',
            style: TextStyle(
              color: Colors.green,
              fontSize: 40.h,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

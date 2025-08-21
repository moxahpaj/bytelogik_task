import 'package:bytelogik/core/services/shared_preference_service.dart';
import 'package:bytelogik/core/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../di.dart';
import 'home_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({required this.name, Key? key}) : super(key: key);
  final String name;

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends ConsumerState<HomeScreen>
    with TickerProviderStateMixin {
  late HomeProvider _homeProvider;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    _homeProvider = ref.watch(homeProvider);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.all(10.h),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hi,\n${widget.name.capitalizeEachWord()}',
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        fontSize: 40.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Prefs().clearPreferencesData();
                        Navigator.pop(context);
                      },
                      child: Icon(Icons.logout, color: Colors.red),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Center(
                  child: TweenAnimationBuilder(
                    tween: Tween<double>(begin: 0.1, end: 1.0),
                    duration: const Duration(milliseconds: 1000),
                    curve: Curves.easeOutBack,
                    builder: (context, scale, child) {
                      return Transform.scale(
                        scale: scale,
                        child: Text(
                          'Welcome!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 40.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Count: ${_homeProvider.count}',
                      style: TextStyle(fontSize: 40.sp),
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              _homeProvider.decrease();
                            },
                            child: Icon(Icons.remove),
                          ),
                        ),
                        SizedBox(width: 10.h),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              _homeProvider.increase();
                            },
                            child: Icon(Icons.add),
                          ),
                        ),
                        SizedBox(width: 10.h),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              _homeProvider.reset();
                            },
                            child: Text('Reset'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

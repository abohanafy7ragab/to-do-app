import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce/hive.dart';
import 'package:to_do_app/fetures/creating_profile/create_profile_screen.dart';
import 'package:to_do_app/fetures/home/home_screen.dart';

class ToDoApp extends StatelessWidget {
  const ToDoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(414, 873),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home:firestOpen() ? CreateProfileScreen() : HomeScreen(),
      ),
    );
  }
}

bool firestOpen() {
  return Hive.box('app_settings').get('first_run', defaultValue: true);
}

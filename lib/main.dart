import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:room_service_app/core/di/di.dart';
import 'package:room_service_app/core/notifications/fcm_helper.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/core/utils/global.dart';
import 'package:room_service_app/data/dataSources/local_data_source.dart';
import 'package:room_service_app/firebase_options.dart';
import 'package:room_service_app/presentation/screens/splashScreen/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Injector.setUp();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FCMHelper.instance().initMessaging();

  await Injector.resolve<LocalDataSource>().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKeyGlobal,
      title: 'Room Service',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

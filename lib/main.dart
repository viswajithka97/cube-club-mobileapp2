import 'package:cubeclubapp/utils/global.dart';
import 'package:cubeclubapp/utils/loading_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Cube Club',
      debugShowCheckedModeBanner: false,
      initialBinding: GlobalBindings(),
      home: const LoadingScreen(),
    );
  }
}

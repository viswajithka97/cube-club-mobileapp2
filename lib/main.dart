import 'dart:developer';

import 'package:Dopamine.fit/utils/global.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/constants.dart';
import 'utils/loading_screen.dart';
import 'utils/notification_code.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  await notificationMainMethod();

  if (kReleaseMode) {
    final storage = GetStorage();
    String userId = storage.read("user_id") ?? "";
    if (userId != "") {
      FirebaseCrashlytics.instance.setUserIdentifier(userId);
      FirebaseAnalytics.instance.setUserId(id: userId);
    }
    FlutterError.onError = (errorDetails) {
      FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
    };
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
  }
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

FirebaseAnalytics firebaseanalytics = FirebaseAnalytics.instance;
final FirebaseAnalyticsObserver observer =
    FirebaseAnalyticsObserver(analytics: firebaseanalytics);

bool is_intro_viewed = true;

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();

    if (kReleaseMode) {
      getOnboardingData();
    }
  }

  Future<bool> getOnboardingData() async {
    final sharePref = await SharedPreferences.getInstance();
    final val = await sharePref.getBool("is_intro_viewed") ?? false;

    log("is_intro_viewed " + val.toString());

    is_intro_viewed = val;
    return val;
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Cube Club',
      defaultTransition: Transition.noTransition,
      navigatorObservers: <NavigatorObserver>[observer],
      theme: ThemeData(
        scaffoldBackgroundColor: kwhite,
        fontFamily: "poppins",
        dialogTheme: const DialogTheme(
          backgroundColor: kwhite,
          elevation: 0,
        ),
        menuBarTheme: const MenuBarThemeData(
          style: MenuStyle(
            backgroundColor: MaterialStatePropertyAll(kwhite),
          ),
        ),
        cupertinoOverrideTheme: MaterialBasedCupertinoThemeData(
            materialTheme: ThemeData(
          switchTheme: const SwitchThemeData(
              thumbColor: MaterialStatePropertyAll(primaryColor)),
        )),
        switchTheme: const SwitchThemeData(
            thumbColor: MaterialStatePropertyAll(primaryColor)),
        useMaterial3: false,
        bottomSheetTheme: const BottomSheetThemeData(backgroundColor: kwhite),
        tabBarTheme:
            const TabBarTheme(overlayColor: MaterialStatePropertyAll(kwhite)),
        appBarTheme: AppBarTheme(
          color: kwhite,
          iconTheme: const IconThemeData(color: kblack),
          centerTitle: false,
          elevation: 0,
          systemOverlayStyle: appbarCustomOverlay,
          titleTextStyle: TextStyle(
            color: kwhite,
            fontSize: 24,
            fontWeight: FontWeight.w600,
            fontFamily: GoogleFonts.poppins().fontFamily,
          ),
        ),
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue)
            .copyWith(background: primaryBGBlack)
            .copyWith(background: kwhite),
        textTheme: getThemeData(),
      ),
      debugShowCheckedModeBanner: false,
      initialBinding: GlobalBindings(),
      home: const LoadingScreen(),
    );
  }
}

TextTheme getThemeData() {
  return TextTheme(
    displayLarge: const TextStyle(
      fontSize: 24.0,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.4,
      color: kblack,
      fontFamily: poppinsFont,
    ),
    displayMedium: TextStyle(
      fontSize: 18.0,
      color: primaryBGBlack,
      fontWeight: FontWeight.w500,
      fontFamily: GoogleFonts.poppins().fontFamily,
    ),
    displaySmall: TextStyle(
      fontSize: 14.0,
      fontStyle: FontStyle.normal,
      fontFamily: GoogleFonts.poppins().fontFamily,
    ),
    headlineMedium: TextStyle(
      fontSize: 10.0,
      fontStyle: FontStyle.italic,
      fontFamily: GoogleFonts.poppins().fontFamily,
    ),
    headlineLarge: TextStyle(
      fontSize: 20.0,
      fontFamily: GoogleFonts.poppins().fontFamily,
      color: kblack,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.4,
    ),
    titleMedium: TextStyle(
      fontSize: 14.0,
      fontFamily: GoogleFonts.poppins().fontFamily,
      color: kblack,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.4,
    ),
    bodyMedium: TextStyle(
      fontSize: 14.0,
      fontFamily: GoogleFonts.poppins().fontFamily,
      color: kblack,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.2,
    ),
  );
}

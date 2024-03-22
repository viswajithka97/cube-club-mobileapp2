import 'dart:developer';

import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/main.dart';
import 'package:after_layout/after_layout.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../controllers/user_controller.dart';
import '../core/constants.dart';
import '../onboarding/pages/intro_video_page.dart';
import '../onboarding/pages/login_page.dart';
import '../root_page/pages/root_page.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>
    with AfterLayoutMixin<LoadingScreen> {
  final userController = Get.put(UserController());
  @override
  void afterFirstLayout(BuildContext context) => checkFirstSeen();

  void checkFirstSeen() {
    GetStorage storage = GetStorage();
    var status = storage.read('isLoggedin');
    String jwt = storage.read('jwt') ?? '';
    log("status $status");
    Future.delayed(const Duration(milliseconds: 500), () async {
      if (jwt.isNotEmpty && status == true) {
        await userController.getUserDetails();
        userController.getDeviceDetails();

        if (is_intro_viewed == false) {
          Get.offAll(() => const IntroVideoPage(
                is_loggedIn: true,
              ));
        } else {
          Get.offAll(() => const RootPage());
        }
        // Get.offAll(() => const CollectUserDetailsPage());
      } else {
        if (is_intro_viewed == false) {
          Get.offAll(() => const IntroVideoPage(
                is_loggedIn: false,
              ));
        } else {
          Get.offAll(() => const LoginPage());
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height,
      decoration: const BoxDecoration(
        color: primaryColor,
      ),
      child: Center(
        child: Image.asset(AssetImages.cubeLogoPng),
      ),
    );
  }
}

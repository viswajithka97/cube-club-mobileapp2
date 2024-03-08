import 'dart:developer';

import 'package:after_layout/after_layout.dart';
import 'package:cubeclubapp/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../core/constants.dart';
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
    Future.delayed(const Duration(milliseconds: 500), () {
      if (jwt.isNotEmpty) {
        userController.getUserDetails();
        Get.offAll(() => const RootPage());
        // Get.offAll(() => const CollectUserDetailsPage());
      } else {
        Get.offAll(() => const LoginPage());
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
        child: Image.asset("assets/icons/logo_icon.png"),
      ),
    );
  }
}

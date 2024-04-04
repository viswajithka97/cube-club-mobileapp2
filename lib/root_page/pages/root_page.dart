// ignore_for_file: library_private_types_in_public_api

import 'dart:developer';

import 'package:Dopamine.fit/connect_sdk/controller/connect_sdk_controller.dart';
import 'package:Dopamine.fit/post_activity/controller/activity_controller.dart';
import 'package:Dopamine.fit/post_activity/pages/post_activity_page.dart';
import 'package:camera/camera.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';

import '../../connect_sdk/pages/connect_sdk.dart';
import '../../controllers/user_controller.dart';
import '../../home_page/pages/home_page.dart';
import '../../profile_page/pages/profile_page.dart';
import '../../store_page/pages/store_page.dart';
import '../controller/root_page_controller.dart';
import 'widgets/bottom_nav_bar_widget.dart';
import 'widgets/post_options_bottom_sheet.dart';

class RootPage extends StatefulWidget {
  const RootPage({
    super.key,
    this.popupType = "",
  });

  final String popupType;

  @override
  _RootPageState createState() => _RootPageState();
}

List<CameraDescription> cameras = <CameraDescription>[];

class _RootPageState extends State<RootPage> {
  PendingDynamicLinkData? deepLinkBackgroundData;
  FirebaseDynamicLinks dynamicLinks = FirebaseDynamicLinks.instance;
  String deepLink = '';

  final rootPageController = Get.put(RootPageController());
  final userController = Get.find<UserController>();
  final sdkController = Get.find<ConnectSDKController>();

  final _widgetList = [
    const HomePage(),
    const ConnectSDK(),
    const StorePage(),
    const ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();

    SchedulerBinding.instance.addPostFrameCallback(
      (timeStamp) {
        getCameras();
        userController.getUserActivityList();
        sdkController.getTrackData();
        // showing popups while user opens the app

        userController.showWelcomePopup(
          popupType: widget.popupType,
          // popupType: "welcome",
          context: context,
        );
        intiDynamicLinks();
      },
    );
  }

  intiDynamicLinks() async {
    log("called init dynamic links");
    deepLinkBackgroundData =
        await FirebaseDynamicLinks.instance.getInitialLink();
    log(deepLinkBackgroundData.toString());
    if (deepLinkBackgroundData != null) {
      deepLink = deepLinkBackgroundData!.link.toString();
      log(deepLink.toString());
      final type = deepLink.split('/').last;
      log("dynamic link type" + type);

      _checkDynamicLinkType(type);
    }

    dynamicLinks.onLink.listen((dynamicLinkData) {
      log("App is on in backbround");

      final uri = dynamicLinkData.link.toString();
      log(uri.toString());
      final type = uri.split('/').last;
      log("dynamic link type" + type);

      _checkDynamicLinkType(type);
    });
  }

  void _checkDynamicLinkType(String type) {
    // https: //cubeclub.dopamine.fit/post?type=${productType}&productId=${productId}
    if (type.isEmpty) {
      openPostBottomSheet(context, rootPageController);
    } else {
      final productId = type.split("productId=").last;
      //?? TODO for fetching the type
      // final typeee = type.split("type=").last;
      // final postType = typeee.split("").first;

      if (productId != "") {
        final activityController =
            Get.put(ActivityController(), permanent: true);
        activityController.product_id.value = productId;
        activityController.getProductDetailsById();
        Get.to(
          () => PostActivityPage(),
          transition: Transition.cupertino,
        );
      }
    }
  }

  getCameras() async {
    cameras = await availableCameras();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RootPageController>(
      id: "bottom_nav_bar",
      builder: (controller) {
        return Scaffold(
          body: Stack(
            children: [
              _widgetList[rootPageController.bottomBarSelectedIndex.value],
              Align(
                alignment: Alignment.bottomCenter,
                child: CustomBottomNavigationBar(),
              ),
            ],
          ),
        );
      },
    );
  }
}

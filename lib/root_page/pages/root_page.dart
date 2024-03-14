// ignore_for_file: library_private_types_in_public_api

import 'package:camera/camera.dart';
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
import 'widgets/welcome_popup.dart';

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
  final rootPageController = Get.put(RootPageController());
  final userController = Get.find<UserController>();

  final _widgetList = [
    const HomePage(),
    const ConnectSDK(),
    const StorePage(),
    const ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    getCameras();
    userController.getUserActivityList();

    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      if (widget.popupType == "welcome") {
        welcomePopup(context);
      }
    });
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
              IndexedStack(
                index: rootPageController.bottomBarSelectedIndex.value,
                children: _widgetList,
              ),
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

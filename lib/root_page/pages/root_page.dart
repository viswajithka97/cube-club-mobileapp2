// ignore_for_file: library_private_types_in_public_api

import 'package:camera/camera.dart';
import 'package:cubeclubapp/controllers/user_controller.dart';
import 'package:cubeclubapp/root_page/controller/root_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../connect_sdk/pages/connect_sdk.dart';
import '../../home_page/pages/home_page.dart';
import '../../profile_page/pages/profile_page.dart';
import '../../store_page/pages/store_page.dart';
import 'widgets/bottom_nav_bar_widget.dart';

class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  _RootPageState createState() => _RootPageState();
}

List<CameraDescription> cameras = <CameraDescription>[];

class _RootPageState extends State<RootPage> {
  final userController = Get.find<UserController>();
  @override
  void initState() {
    super.initState();
    getCameras();
    userController.getUserDetails();
  }

  getCameras() async {
    cameras = await availableCameras();
  }

  final _widgetList = [
    const HomePage(),
    const ConnectSDK(),
    const StorePage(),
    const ProfilePage(),
  ];
  final rootPageController = Get.put(RootPageController());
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

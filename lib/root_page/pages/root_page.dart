// ignore_for_file: library_private_types_in_public_api

import 'package:cubeclubapp/core/constants.dart';
import 'package:cubeclubapp/root_page/controller/root_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'widgets/bottom_nav_bar_widget.dart';

class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  _RootPageState createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  final _widgetList = [
    const Scaffold(
      backgroundColor: primaryColor,
    ),
    const Scaffold(),
    const Scaffold(),
    const Scaffold(),
    const Scaffold(),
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

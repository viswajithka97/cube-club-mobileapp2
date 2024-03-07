import 'package:cubeclubapp/root_page/controller/root_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../controllers/user_controller.dart';
import '../../../utils/common_widgets.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  final userController = Get.find<UserController>();
  final rootPageController = Get.find<RootPageController>();

  CustomBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          const BottomNavigationWidget(),
          Padding(
            padding: const EdgeInsets.only(bottom: 18.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                KContainer(
                  height: 50,
                  width: 50,
                  padding: const EdgeInsets.all(8),
                  child: SvgPicture.asset(
                    rootPageController.bottomBarSelectedIndex.value == 0
                        ? "assets/icons/home_icon_active.svg"
                        : "assets/icons/home_icon_inactive.svg",
                  ),
                  ontap: () {
                    HapticFeedback.mediumImpact();
                    rootPageController.bottomBarSelectedIndex.value = 0;
                    rootPageController.update(["bottom_nav_bar"]);
                  },
                ),
                KContainer(
                  height: 50,
                  width: 50,
                  padding: const EdgeInsets.all(8),
                  child: SvgPicture.asset(
                    rootPageController.bottomBarSelectedIndex.value == 1
                        ? "assets/icons/connect_icon_active.svg"
                        : "assets/icons/connect_icon_inactive.svg",
                  ),
                  ontap: () {
                    // homePageController.resetColor();
                    rootPageController.bottomBarSelectedIndex.value = 1;
                    rootPageController.update(["bottom_nav_bar"]);
                    HapticFeedback.mediumImpact();
                  },
                ),
                // activity icon
                const KContainer(
                  height: 50,
                  width: 50,
                ),
                // store icon
                KContainer(
                  height: 50,
                  width: 50,
                  padding: const EdgeInsets.all(8),
                  child: SvgPicture.asset(
                    rootPageController.bottomBarSelectedIndex.value == 3
                        ? "assets/icons/store_icon_active.svg"
                        : "assets/icons/store_icon_inactive.svg",
                    height: 34,
                    width: 34,
                  ),
                  ontap: () {
                    rootPageController.bottomBarSelectedIndex.value = 3;
                    HapticFeedback.mediumImpact();
                    rootPageController.update(["bottom_nav_bar"]);
                  },
                ),
                // profile icon
                KContainer(
                  height: 50,
                  width: 50,
                  padding: const EdgeInsets.all(8),
                  child: SvgPicture.asset(
                    rootPageController.bottomBarSelectedIndex.value == 4
                        ? "assets/icons/profile_icon_active.svg"
                        : "assets/icons/profile_icon_inactive.svg",
                    height: 34,
                    width: 34,
                  ),
                  ontap: () {
                    // homePageController.resetColor();
                    rootPageController.bottomBarSelectedIndex.value = 4;
                    HapticFeedback.mediumImpact();
                    rootPageController.update(["bottom_nav_bar"]);
                  },
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 64,
            child: KContainer(
              ontap: () {
                rootPageController.bottomBarSelectedIndex.value = 2;
                rootPageController.update(["bottom_nav_bar"]);
                HapticFeedback.mediumImpact();
              },
              height: 50,
              width: 50,
              child: SvgPicture.asset(
                "assets/icons/activity_icon.svg",
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BottomNavigationWidget extends StatefulWidget {
  const BottomNavigationWidget({super.key});

  @override
  _BottomNavigationWidgetState createState() => _BottomNavigationWidgetState();
}

class _BottomNavigationWidgetState extends State<BottomNavigationWidget> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(MediaQuery.of(context).size.width, 94),
      painter: RPSCustomPainter(),
    );
  }
}

class RPSCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint0Fill = Paint()..style = PaintingStyle.fill;
    paint0Fill.color = const Color(0xff1A1919).withOpacity(1.0);
    canvas.drawRRect(
        RRect.fromRectAndCorners(
            Rect.fromLTWH(size.width * 0.3615385, size.height * 0.8510638,
                size.width * 0.2794872, size.height * 0.06382979),
            bottomRight: Radius.circular(size.width * 0.007692308),
            bottomLeft: Radius.circular(size.width * 0.007692308),
            topLeft: Radius.circular(size.width * 0.007692308),
            topRight: Radius.circular(size.width * 0.007692308)),
        paint0Fill);

    Path path_1 = Path();
    path_1.moveTo(size.width * 0.5859205, size.height * 0.2168330);
    path_1.cubicTo(
        size.width * 0.5822205,
        size.height * 0.2441383,
        size.width * 0.5754974,
        size.height * 0.2604617,
        size.width * 0.5620513,
        size.height * 0.2931085);
    path_1.lineTo(size.width * 0.5257949, size.height * 0.3811319);
    path_1.cubicTo(
        size.width * 0.5128487,
        size.height * 0.4125617,
        size.width * 0.5063744,
        size.height * 0.4282777,
        size.width * 0.4992974,
        size.height * 0.4282777);
    path_1.cubicTo(
        size.width * 0.4922179,
        size.height * 0.4282777,
        size.width * 0.4857462,
        size.height * 0.4125617,
        size.width * 0.4728000,
        size.height * 0.3811319);
    path_1.lineTo(size.width * 0.4365436, size.height * 0.2931085);
    path_1.cubicTo(
        size.width * 0.4230974,
        size.height * 0.2604617,
        size.width * 0.4163718,
        size.height * 0.2441383,
        size.width * 0.4126744,
        size.height * 0.2168330);
    path_1.cubicTo(
        size.width * 0.4089744,
        size.height * 0.1895266,
        size.width * 0.4089744,
        size.height * 0.1562202,
        size.width * 0.4089744,
        size.height * 0.08960681);
    path_1.lineTo(size.width * 0.4089744, 0);
    path_1.lineTo(0, 0);
    path_1.lineTo(0, size.height);
    path_1.lineTo(size.width, size.height);
    path_1.lineTo(size.width, 0);
    path_1.lineTo(size.width * 0.5896205, 0);
    path_1.lineTo(size.width * 0.5896205, size.height * 0.08960691);
    path_1.cubicTo(
        size.width * 0.5896205,
        size.height * 0.1562202,
        size.width * 0.5896205,
        size.height * 0.1895266,
        size.width * 0.5859205,
        size.height * 0.2168330);
    path_1.close();

    Paint paint1Fill = Paint()..style = PaintingStyle.fill;
    paint1Fill.color = Colors.white.withOpacity(1.0);
    canvas.drawPath(path_1, paint1Fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

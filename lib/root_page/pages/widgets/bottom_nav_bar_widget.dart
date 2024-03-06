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
    return Stack(
      alignment: Alignment.center,
      children: [
        const BottomNavigationWidget(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            KContainer(
              height: 50,
              width: 50,
              padding: const EdgeInsets.all(8),
              child: SvgPicture.asset(
                rootPageController.bottomBarSelectedIndex.value == 0
                    ? "images/home_icon_active.svg"
                    : "images/home_icon_inactive.svg",
                color: null,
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
                    ? "images/challenge_icon_active.svg"
                    : "images/challenge_icon_inactive.svg",
              ),
              ontap: () {
                // homePageController.resetColor();
                rootPageController.bottomBarSelectedIndex.value = 1;
                rootPageController.update(["bottom_nav_bar"]);
                HapticFeedback.mediumImpact();
              },
            ),
            KContainer(
              height: 50,
              width: 50,
              padding: const EdgeInsets.all(8),
              child: SvgPicture.asset(
                rootPageController.bottomBarSelectedIndex.value == 2
                    ? "images/profile_icon_active.svg"
                    : "images/profile_icon_inactive.svg",
                color: null,
                height: 34,
                width: 34,
              ),
              ontap: () {
                // homePageController.resetColor();
                rootPageController.bottomBarSelectedIndex.value = 2;
                HapticFeedback.mediumImpact();
                rootPageController.update(["bottom_nav_bar"]);
              },
            ),
          ],
        ),
      ],
    );
  }
}

class BottomNavigationWidget extends StatefulWidget {
  const BottomNavigationWidget({super.key});

  @override
  _BottomNavigationWidgetState createState() => _BottomNavigationWidgetState();
}

class _BottomNavigationWidgetState extends State<BottomNavigationWidget>
    with SingleTickerProviderStateMixin {
  final controller = Get.find<RootPageController>();

  @override
  void dispose() {
    // controller.animationController!.dispose();

    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    // controller.animationController = AnimationController(
    //   duration: const Duration(milliseconds: 200),
    //   vsync: this,
    // );

    // controller.colorAnimation = ColorTween(
    //   begin: kwhite,
    //   end: kblack,
    // ).animate(controller.animationController!);

    // controller.radiusAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
    //   CurvedAnimation(
    //     parent: controller.animationController!,
    //     curve: Curves.easeOut,
    //   ),
    // );
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(MediaQuery.of(context).size.width, 94),
      painter: RPSCustomPainter(
          // controller.colorAnimation!.value!,
          // controller.animationController!.value,
          ),
    );

    //  AnimatedBuilder(
    //   animation: Listenable.merge(
    //       [controller.colorAnimation, controller.radiusAnimation]),
    //   builder: (context, child) {
    //     return CustomPaint(
    //       size: Size(MediaQuery.of(context).size.width, 94),
    //       painter: RPSCustomPainter(
    //         controller.colorAnimation!.value!,
    //         controller.animationController!.value,
    //       ),
    //     );
    //   },
    // );
  }
}

class RPSCustomPainter extends CustomPainter {
  // RPSCustomPainter(this.color, this.progress);

  // final Color color;
  // final double progress;
  final controller = Get.find<RootPageController>();

  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(0, size.height * 0.3212649);
    path_0.cubicTo(
        0,
        size.height * 0.1478979,
        size.width * 0.01,
        size.height * 0.01116000,
        size.width * 0.08030080,
        size.height * 0.02424170);
    path_0.lineTo(size.width * 0.3301707, size.height * 0.09967426);
    path_0.cubicTo(
        size.width * 0.4432293,
        size.height * 0.1338053,
        size.width * 0.5567707,
        size.height * 0.1338053,
        size.width * 0.6698293,
        size.height * 0.09967426);
    path_0.lineTo(size.width * 0.9196987, size.height * 0.02424170);
    path_0.cubicTo(size.width, size.height * 0.01116000, size.width,
        size.height * 0.1478979, size.width, size.height * 0.3212649);
    path_0.lineTo(size.width, size.height);
    path_0.lineTo(0, size.height);
    path_0.lineTo(0, size.height * 0.3212649);
    path_0.close();

    // Create a radial gradient
    // Paint paint = Paint()
    //   ..style = PaintingStyle.fill
    //   ..shader = RadialGradient(
    //     center: Alignment.center,
    //     radius: progress * 20, // Use animation progress for radius
    //     colors: [
    //       colorScheme.background,
    //       kwhite,
    //     ],
    //     stops: [0.0, 1.0],
    //   ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    Paint paint0Fill = Paint()..style = PaintingStyle.fill;
    paint0Fill.color =
        //  controller.bottomBarSelectedIndex.value == 2
        //     ? Color(0xff171717)
        //     :
        Colors.white.withOpacity(1.0);

    canvas.drawPath(path_0, paint0Fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

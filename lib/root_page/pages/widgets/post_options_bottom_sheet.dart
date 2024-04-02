import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/post_activity/controller/activity_controller.dart';
import 'package:Dopamine.fit/post_activity/pages/widgets/product_qr_scan.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';
import '../../../post_activity/pages/post_activity_page.dart';
import '../../../utils/button_delay.dart';
import '../../controller/root_page_controller.dart';
import 'surpise_with_ai_popup.dart';

openPostBottomSheet(BuildContext context, RootPageController controller) {
  Get.bottomSheet(
    backgroundColor: kwhite,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(8),
        topRight: Radius.circular(8),
      ),
    ),
    SizedBox(
      height: Get.height / 3.5,
      child: Column(
        children: [
          kheight10,
          Container(
            width: 32,
            height: 4,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: const Color(0xffbdbfc1),
            ),
          ),
          kheight30,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                _ImageTextWidget(
                  icon: ActivityAssets.qr_scan_icon,
                  text: "Scan and log",
                  ontap: () {
                    buttonOntapDelayMethod(
                      ontap: () {
                        Get.back();
                        Get.to(
                          () => const ProductQRScan(),
                          transition: Transition.cupertino,
                        );
                      },
                    );
                  },
                ),
                kheight30,
                _ImageTextWidget(
                  icon: ActivityAssets.post_activity_icon,
                  text: "Post your activity",
                  ontap: () {
                    buttonOntapDelayMethod(
                      ontap: () {
                        Get.back();
                        Get.to(
                          () => const PostActivityPage(),
                          transition: Transition.cupertino,
                        );
                      },
                    );
                  },
                ),
                kheight30,
                _ImageTextWidget(
                  icon: ActivityAssets.ai_workout_icon,
                  text: "Generate AI workout",
                  ontap: () {
                    buttonOntapDelayMethod(
                      ontap: () {
                        final activityController =
                            Get.put(ActivityController(), permanent: true);
                        activityController.getCategory(is_ai: true);
                        Get.back();
                        aiWorkoutPopup(context, activityController);
                      },
                    );
                  },
                ),
              ],
            ),
          )
        ],
      ),
    ),
  );
}

class _ImageTextWidget extends StatelessWidget {
  final String text, icon;
  final VoidCallback ontap;

  const _ImageTextWidget({
    required this.text,
    required this.icon,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return Bounceable(
      onTap: ontap,
      child: Row(
        children: [
          SvgPicture.asset(icon),
          kwidth10,
          Text(
            text,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
              fontFamily: "poppins",
              letterSpacing: -0.4,
            ),
          )
        ],
      ),
    );
  }
}

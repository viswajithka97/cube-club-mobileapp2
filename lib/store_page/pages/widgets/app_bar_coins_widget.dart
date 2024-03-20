import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:get/get.dart';

import '../../../controllers/user_controller.dart';
import '../../../core/asset_images.dart';
import '../../../core/constants.dart';
import 'coupon_list_bottom_sheet.dart';

class AppBarCoinsWidget extends StatelessWidget {
  final bool is_ontap_enabled;
  const AppBarCoinsWidget({
    this.is_ontap_enabled = true,
    required this.userController,
  });

  final UserController userController;

  @override
  Widget build(BuildContext context) {
    return Bounceable(
      onTap: () {
        if (is_ontap_enabled) {
          couponsListBottomSheet(context);
        }
      },
      child: Container(
        height: 40,
        margin: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(61),
          border: Border.all(
            color: Color(0xffF7F5F2),
          ),
        ),
        child: Row(
          children: [
            Image.asset(
              AssetImages.coinsIcon,
              height: 24,
              width: 24,
            ),
            kwidth10,
            Obx(() {
              return Text(
                userController.user.value.totalCoins.toString(),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  fontStyle: FontStyle.italic,
                  letterSpacing: -0.4,
                  color: kblack,
                  fontFamily: poppinsFont,
                ),
              );
            })
          ],
        ),
      ),
    );
  }
}

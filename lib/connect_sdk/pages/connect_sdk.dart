import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../core/asset_images.dart';
import '../../core/constants.dart';

class ConnectSDK extends StatefulWidget {
  const ConnectSDK({super.key});

  @override
  State<ConnectSDK> createState() => _ConnectSDKState();
}

class _ConnectSDKState extends State<ConnectSDK> {
  @override
  Widget build(BuildContext context) {
    return Container(
        child: Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            SvgPicture.asset(
              AssetImages.cubeLogoSvg,
              height: 30,
              width: 30,
            ),
            kwidth4,
            const Text(
              "Connected Devices",
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 20,
                color: kblack,
                letterSpacing: -0.4,
                fontFamily: "poppins",
              ),
            )
          ],
        ),
      ),
      backgroundColor: Color(
        0xffF7F5F2,
      ),
      body: Container(
        height: Get.height,
        width: Get.width,
        decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(SDKAssets.coming_soon), fit: BoxFit.cover),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Gap(60),
            Text(
              "COMING SOON",
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 21,
                letterSpacing: 5,
                fontFamily: poppinsFont,
              ),
            ),
            kheight10,
            Text(
              "Exciting features are on the way",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: primaryBGCharcoal,
                fontFamily: poppinsFont,
              ),
            )
          ],
        ),
      ),
    ));
  }
}

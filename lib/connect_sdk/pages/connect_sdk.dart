import 'package:Dopamine.fit/core/constants.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ConnectSDK extends StatefulWidget {
  const ConnectSDK({super.key});

  @override
  State<ConnectSDK> createState() => _ConnectSDKState();
}

class _ConnectSDKState extends State<ConnectSDK> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      // backgroundColor: Color(
      // 0xffFCFBF8,
      // ),
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: transparent,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            Stack(
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    "Smart Devices",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 24,
                      color: kblack,
                      letterSpacing: -0.4,
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Icon(Icons.info_outline).paddingOnly(top: 6),
                )
              ],
            ),
            Gap(23),
          ],
        ),
      ),
    );
  }
}

import 'package:Dopamine.fit/core/constants.dart';
import 'package:countup/countup.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ConnectSDK extends StatefulWidget {
  const ConnectSDK({super.key});

  @override
  State<ConnectSDK> createState() => _ConnectSDKState();
}

class _ConnectSDKState extends State<ConnectSDK> {
  bool isConnected = true;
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
            isConnected ? _SDKConnectedWidget() : _SDKDisableWidget(),
          ],
        ),
      ),
    );
  }
}

class _SDKConnectedWidget extends StatelessWidget {
  const _SDKConnectedWidget();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Current Weight",
          style: TextStyle(
            color: kblack.withOpacity(0.3),
            fontWeight: FontWeight.w600,
            fontSize: 14,
            letterSpacing: -0.4,
          ),
        ),
        kheight4,
        Row(
          children: [],
        )
      ],
    );
  }
}

class _SDKDisableWidget extends StatelessWidget {
  const _SDKDisableWidget();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "No Active Devices",
          style: TextStyle(
            color: kblack.withOpacity(0.3),
            fontWeight: FontWeight.w600,
            fontSize: 14,
            letterSpacing: -0.4,
          ),
        ),
        kheight4,
        Countup(
          begin: 0,
          end: 0,
          duration: Duration(seconds: 3),
          separator: '.',
          style: TextStyle(
            fontSize: 64,
            fontWeight: FontWeight.w700,
            color: kblack,
            letterSpacing: -0.4,
          ),
        ),
        kheight8,
      ],
    );
  }
}

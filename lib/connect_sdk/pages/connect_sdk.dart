import 'package:Dopamine.fit/connect_sdk/controller/connect_sdk_controller.dart';
import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/core/constants.dart';
import 'package:Dopamine.fit/utils/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:rive/rive.dart' as rv;

class ConnectSDK extends StatefulWidget {
  const ConnectSDK({super.key});

  @override
  State<ConnectSDK> createState() => _ConnectSDKState();
}

class _ConnectSDKState extends State<ConnectSDK> {
  final connectSdkController = Get.put(ConnectSDKController());

  @override
  void initState() {
    super.initState();
    connectSdkController.checkBluetoothPermission();
  }

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      return Scaffold(
        backgroundColor: transparent,
        body: Stack(
          children: [
            _BodyWidget(connectSdkController: connectSdkController),
            // rive animation widget

            Align(
                alignment: Alignment.topCenter,
                child: _WeightRiveWidget(
                    connectSdkController: connectSdkController)),

            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    Gap(kToolbarHeight),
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
                        ),
                      ],
                    ),
                    Gap(24),
                    GetBuilder<ConnectSDKController>(
                      id: "connect",
                      builder: (controller) {
                        return controller.isConnected
                            ? _SDKConnectedWidget()
                            : _SDKDisableWidget();
                      },
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}

class _BodyWidget extends StatelessWidget {
  const _BodyWidget({
    required this.connectSdkController,
  });

  final ConnectSDKController connectSdkController;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: GetBuilder<ConnectSDKController>(
          id: "connect",
          builder: (controller) {
            return Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
              child: controller.isConnected == false
                  ? _ConnectSdkWidget(
                      connectSdkController: connectSdkController)
                  : SingleChildScrollView(
                      child: Column(
                        children: [],
                      ),
                    ),
            );
          }),
    );
  }
}

class _ConnectSdkWidget extends StatelessWidget {
  const _ConnectSdkWidget({
    required this.connectSdkController,
  });

  final ConnectSDKController connectSdkController;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Gap(200),
        Text(
          "Do you own a Smart Device ?",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 24,
            letterSpacing: -0.2,
            fontFamily: poppinsFont,
            color: kblack,
          ),
        ),
        kheight12,
        Text(
          "Our app works seamlessly with smart devices to enhance your experience.",
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14,
            letterSpacing: -0.2,
            fontFamily: poppinsFont,
            color: Color(0xff999997),
          ),
          textAlign: TextAlign.center,
        ),
        Gap(32),
        PrimaryButton(
          title: "Fetch Data",
          onTap: () {
            connectSdkController.connectWeightScale();
          },
        ),
      ],
    );
  }
}

class _WeightRiveWidget extends StatelessWidget {
  const _WeightRiveWidget({
    required this.connectSdkController,
  });

  final ConnectSDKController connectSdkController;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ConnectSDKController>(
      id: "rive_animation",
      builder: (controller) {
        return GestureDetector(
          onTap: () {
            controller.controlRive(triggerName: "Start");
          },
          child: SizedBox(
            width: Get.width,
            child: AspectRatio(
              aspectRatio: 1 / 1,
              child: rv.RiveAnimation.asset(
                RiveAssets.weight_scale_rive,
                controllers: [
                  connectSdkController.riveController!,
                ],
                fit: BoxFit.cover,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SDKConnectedWidget extends StatelessWidget {
  _SDKConnectedWidget();
  final sdkController = Get.find<ConnectSDKController>();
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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              KContainer(
                ontap: () {},
                height: 48,
                width: 48,
                padding: EdgeInsets.all(10),
                borderRadius: BorderRadius.circular(12),
                color: kwhite.withOpacity(0.27),
                child: SvgPicture.asset(SDKAssets.sdk_analytics_icon),
              ),
              _WeightCountWidget(),
              KContainer(
                ontap: () {
                  sdkController.connectWeightScale();
                },
                height: 48,
                width: 48,
                padding: EdgeInsets.all(10),
                borderRadius: BorderRadius.circular(12),
                color: kwhite.withOpacity(0.27),
                child: SvgPicture.asset(SDKAssets.sdk_refresh_icon),
              ),
            ],
          ),
        ),
        kheight10,

        FittedBox(
          child: KContainer(
            ontap: () {},
            borderRadius: BorderRadius.circular(24),
            color: kblack,
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 30),
            child: Center(
              child: Text(
                "Log Weight",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  letterSpacing: -0.4,
                  color: primaryColor,
                ),
              ),
            ),
          ),
        ),
        // kheight,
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
        _WeightCountWidget(),
        kheight8,
        Text(
          "Kg",
          style: TextStyle(
            color: kwhite,
            fontWeight: FontWeight.w700,
            fontSize: 14,
            letterSpacing: -0.4,
          ),
        ),
      ],
    );
  }
}

class _WeightCountWidget extends StatelessWidget {
  const _WeightCountWidget();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ConnectSDKController>(
      id: "count",
      builder: (controller) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            kwidth10,
            Text(
              // begin: 0,
              // end: controller.end_value,
              // duration: Duration(seconds: 3),
              // separator: '.',
              controller.end_value.toString(),
              style: TextStyle(
                fontSize: 64,
                fontWeight: FontWeight.w700,
                color: kblack,
                fontFamily: poppinsFont,
                letterSpacing: -0.4,
              ),
            ),
            kwidth8,
            Text(
              "Kg",
              style: TextStyle(
                color: kwhite,
                fontWeight: FontWeight.w700,
                fontSize: 14,
                letterSpacing: -0.4,
              ),
            ),
          ],
        );
      },
    );
  }
}

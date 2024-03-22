import 'package:Dopamine.fit/connect_sdk/controller/connect_sdk_controller.dart';
import 'package:Dopamine.fit/connect_sdk/pages/widgets/sdk_values_widget.dart';
import 'package:Dopamine.fit/connect_sdk/pages/widgets/show_metrics_info.dart';
import 'package:Dopamine.fit/core/constants.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import 'widgets/connect_sdk_widget.dart';
import 'widgets/sdk_connected_widget.dart';
import 'widgets/sdk_disabled_widget.dart';
import 'widgets/weight_rive_widget.dart';

class ConnectSDK extends StatefulWidget {
  const ConnectSDK({super.key});

  @override
  State<ConnectSDK> createState() => _ConnectSDKState();
}

class _ConnectSDKState extends State<ConnectSDK> {
  final connectSdkController = Get.find<ConnectSDKController>();

  @override
  void initState() {
    super.initState();
    connectSdkController.checkBluetoothPermission();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: transparent,
      body: Stack(
        children: [
          _BodyWidget(connectSdkController: connectSdkController),
          // rive animation widget

          Align(
              alignment: Alignment.topCenter,
              child:
                  WeightRiveWidget(connectSdkController: connectSdkController)),

          // weight ui widget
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
                        child: GestureDetector(
                            onTap: () {
                              openMetricsInfoSheet(context);
                            },
                            child:
                                Icon(Icons.info_outline).paddingOnly(top: 6)),
                      ),
                    ],
                  ),
                  Gap(24),
                  GetBuilder<ConnectSDKController>(
                    id: "connect",
                    builder: (controller) {
                      return controller.isConnected
                          ? SDKConnectedWidget()
                          : SDKDisableWidget();
                    },
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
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
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
            child: controller.isConnected == false
                ? ConnectSdkWidget(connectSdkController: connectSdkController)
                : SdkValuesWidget(),
          );
        },
      ),
    );
  }
}

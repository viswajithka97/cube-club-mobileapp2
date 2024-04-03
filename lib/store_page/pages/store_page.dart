import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/core/constants.dart';
import 'package:Dopamine.fit/store_page/controller/coupon_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../root_page/controller/root_page_controller.dart';
import 'widgets/app_bar_coins_widget.dart';

class StorePage extends StatefulWidget {
  const StorePage({super.key});

  @override
  State<StorePage> createState() => _StorePageState();
}

class _StorePageState extends State<StorePage> {
  final couponControler = Get.put(CouponController());
  bool isLoading = true;
  final userController = Get.find<UserController>();
  final rootPageController = Get.find<RootPageController>();

  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    if (mounted) {
      controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setNavigationDelegate(
          NavigationDelegate(
            onProgress: (int progress) {},
            onPageFinished: (String url) {
              setState(() {
                isLoading = false;
                rootPageController.productUrl.value = "";
              });
            },
          ),
        )
        ..loadRequest(Uri.parse(rootPageController.productUrl.value.isEmpty
            ? storeUrl
            : rootPageController.productUrl.value));
      couponControler.getAvailableCoupons();
      couponControler.getClaimedCoupons();
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: kToolbarHeight + 20,
        title: Text(
          "Cube Store",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontStyle: FontStyle.italic,
            fontSize: 24,
            color: kblack,
            letterSpacing: -0.4,
            fontFamily: poppinsFont,
          ),
        ),
        actions: [
          AppBarCoinsWidget(userController: userController),
        ],
      ),
      body: SafeArea(
        child: Stack(
          children: [
            WebViewWidget(
              controller: controller,
            ),
            isLoading
                ? const Center(
                    child: CircularProgressIndicator.adaptive(),
                  )
                : const SizedBox()
          ],
        ),
      ),
    );
  }
}

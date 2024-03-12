import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/core/constants.dart';
import 'package:Dopamine.fit/store_page/controller/coupon_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'widgets/app_bar_coins_widget.dart';

class StorePage extends StatefulWidget {
  const StorePage({super.key});

  @override
  State<StorePage> createState() => _StorePageState();
}

class _StorePageState extends State<StorePage>
    with AutomaticKeepAliveClientMixin {
  final couponControler = Get.put(CouponController());
  bool isLoading = true;
  final userController = Get.find<UserController>();

  @override
  void initState() {
    super.initState();

    couponControler.getAvailableCoupons();
    couponControler.getClaimedCoupons();
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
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
            WebView(
              key: const PageStorageKey('myWebView'),
              onPageFinished: (url) {
                setState(() {
                  isLoading = false;
                });
              },
              javascriptMode: JavascriptMode.unrestricted,
              initialUrl: "https://thecubeclub.com/collections/inapp",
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

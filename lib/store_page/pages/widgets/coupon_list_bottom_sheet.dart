import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';
import '../../../home_page/pages/widgets/sliver_custom_widget.dart';
import 'app_bar_coins_widget.dart';
import 'buy_coupons_widget.dart';
import 'claimed_coupons_widget.dart';

Future<dynamic> couponsListBottomSheet(BuildContext context) {
  final userController = Get.find<UserController>();
  final TabController tabController =
      TabController(length: 2, vsync: Scaffold.of(context));

  return Get.bottomSheet(
    Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: kwhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(8),
          topRight: Radius.circular(8),
        ),
      ),
      child: Column(
        children: [
          Gap(10),
          Container(
            width: 32,
            height: 4,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: kblack,
            ),
          ),
          kheight10,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Offers",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  fontStyle: FontStyle.italic,
                  letterSpacing: -0.4,
                  color: kblack,
                  fontFamily: poppinsFont,
                ),
              ),
              AppBarCoinsWidget(
                userController: userController,
                is_ontap_enabled: false,
              ),
            ],
          ),
          kheight10,
          TabBar(
            overlayColor: const MaterialStatePropertyAll(transparent),
            enableFeedback: false,
            controller: tabController,
            indicator: const CustomTabIndicator(),
            labelColor: primaryBGBlack,
            indicatorColor: kblack,
            unselectedLabelColor: primaryBGCharcoal,
            indicatorWeight: 3,
            unselectedLabelStyle: const TextStyle(
              color: Color(0xFF6F7379),
              fontSize: 12,
              fontFamily: 'poppins',
              fontWeight: FontWeight.w500,
              letterSpacing: -0.14,
            ),
            labelStyle: const TextStyle(
              color: Color(0xFF222831),
              fontSize: 14,
              fontFamily: 'poppins',
              fontWeight: FontWeight.w700,
              letterSpacing: -0.14,
            ),
            tabs: [
              Tab(
                text: "Your Coupons",
              ),
              Tab(
                text: "Buy Coupon",
              ),
            ],
          ),
          kheight10,
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: [
                ClaimedCouponsWidget(),
                BuyCouponWidget(),
              ],
            ),
          )
        ],
      ),
    ),
  );
}

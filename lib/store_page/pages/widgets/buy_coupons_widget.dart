import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:get/get.dart';

import '../../../controllers/user_controller.dart';
import '../../../core/asset_images.dart';
import '../../../core/constants.dart';
import '../../../utils/button_delay.dart';
import '../../../utils/log_event_firebase.dart';
import '../../controller/coupon_controller.dart';
import 'add_email_popup.dart';
import 'claim_coins_popup.dart';
import 'insufficient_coins_popup.dart';

class BuyCouponWidget extends StatelessWidget {
  BuyCouponWidget({super.key});

  final userController = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CouponController>(
      builder: (cont) {
        return Container(
          margin: EdgeInsets.only(top: 10),
          child: cont.couponsModelList.isEmpty
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      CouponAssets.couponEmptyState,
                      height: 140,
                    ),
                    kheight10,
                    Text(
                      'No coupons offered yet',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFFAFAFAF),
                        fontSize: 24,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        height: 0.03,
                        letterSpacing: -0.96,
                      ),
                    )
                  ],
                )
              : ListView.separated(
                  shrinkWrap: true,
                  itemBuilder: (context, index) => Bounceable(
                    onTap: () {
                      buttonOntapDelayMethod(ontap: () {
                        if (userController.user.value.totalCoins! <
                            cont.couponsModelList[index].redeemValue!) {
                          log("less coins");
                          insufficientCoinsPopup(context: context);
                        } else {
                          if (userController.user.value.email != "" &&
                              cont.addedEmail.value != "") {
                            log("no email");
                            addEmailPopup(context: context);
                          } else {
                            claimCoinPopup(
                              context: context,
                              title: cont.couponsModelList[index].couponCode!,
                              coins: cont.couponsModelList[index].redeemValue
                                  .toString(),
                              ontap: () {
                                logEventFirebase(
                                    eventName: "redeem_option_click",
                                    userName:
                                        userController.user.value.firstName!);
                                cont.redeemCoupon(
                                  id: int.parse(cont
                                      .couponsModelList[index].priceRuleId!),
                                  endsAt: cont.extractDate(cont
                                      .couponsModelList[index].endDate!
                                      .toString()),
                                  title:
                                      cont.couponsModelList[index].couponCode!,
                                  coupon_title:
                                      cont.couponsModelList[index].couponTitle!,
                                  redeem_value:
                                      cont.couponsModelList[index].redeemValue!,
                                  product_name: cont.couponsModelList[index]
                                          .productName ??
                                      "",
                                  value_type:
                                      cont.couponsModelList[index].offerType!,
                                  value: cont.couponsModelList[index].offer!
                                      .split("-")
                                      .last,
                                  collection_name: cont.couponsModelList[index]
                                          .collectionName ??
                                      "",
                                );
                              },
                            );
                          }
                        }
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Color(0xffF7F5F2),
                        ),
                        borderRadius: kradius8,
                        color: kwhite,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                decoration: ShapeDecoration(
                                  color: kblack,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    "THE CUBE",
                                    style: TextStyle(
                                      color: kwhite,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: -0.4,
                                      fontFamily: poppinsFont,
                                    ),
                                  ),
                                ),
                              ),
                              kwidth16,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 165,
                                    child: Text(
                                      cont.couponsModelList[index]
                                              .couponTitle ??
                                          "",
                                      style: TextStyle(
                                        color: Color(0xFF1C1C1C),
                                        fontSize: 14,
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: -0.56,
                                      ),
                                    ),
                                  ),
                                  kheight10,
                                ],
                              ),
                            ],
                          ),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(60),
                              color: kblack,
                            ),
                            padding: EdgeInsets.symmetric(
                                horizontal: 8, vertical: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Use",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                    color: kwhite,
                                    letterSpacing: -0.4,
                                  ),
                                ),
                                kwidth4,
                                Image.asset(
                                  AssetImages.coinsIcon,
                                  height: 14,
                                ),
                                kwidth4,
                                Text(
                                  cont.couponsModelList[index].redeemValue
                                      .toString(),
                                  style: TextStyle(
                                    color: primaryColor,
                                    fontSize: 14,
                                    fontFamily: 'Outfit',
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.4,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  separatorBuilder: (context, index) => kheight10,
                  itemCount: cont.couponsModelList.length,
                ),
        );
      },
    );
  }
}

// ignore_for_file: deprecated_member_use

import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';
import '../../controller/coupon_controller.dart';

class ClaimedCouponsWidget extends StatelessWidget {
  ClaimedCouponsWidget({
    super.key,
  });

  final couponController = Get.find<CouponController>();

  String convertDateFormat(String originalDateString) {
    // Parse the original date string
    DateTime parsedDate = DateTime.parse(originalDateString);

    // Format the date in the desired format: MM/dd/yyyy
    String formattedDate =
        "${parsedDate.month.toString().padLeft(2, '0')}/${parsedDate.day.toString().padLeft(2, '0')}/${parsedDate.year}";

    return formattedDate;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      child: couponController.claimedCouponsModel.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    CouponAssets.couponEmptyState,
                    height: 140,
                  ),
                  kheight10,
                  Text(
                    'No coupons claimed yet',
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
              ),
            )
          : ListView.separated(
              itemCount: couponController.claimedCouponsModel.length,
              separatorBuilder: (context, index) => kheight16,
              itemBuilder: (context, index) {
                return Container(
                  width: Get.width,
                  padding: EdgeInsets.only(left: 10, bottom: 10, top: 10
                      // horizontal: 16,
                      ),
                  decoration: BoxDecoration(
                    borderRadius: kradius6,
                    border: Border.all(
                      color: borderColor,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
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
                              kwidth6,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: Get.width / 2,
                                    child: Text(
                                      couponController
                                          .claimedCouponsModel[index]
                                          .couponTitle!,
                                      style: TextStyle(
                                        color: kblack,
                                        fontSize: 16,
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: -0.40,
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                          kheight4,
                        ],
                      ),
                      GestureDetector(
                        onTap: () async {
                          await Clipboard.setData(
                            ClipboardData(
                              text: couponController
                                  .claimedCouponsModel[index].discountCode!,
                            ),
                          );
                          final snackBar = SnackBar(
                            behavior: SnackBarBehavior.floating,
                            padding: EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                            duration: Duration(milliseconds: 800),
                            content: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Code Copied"),
                              ],
                            ),
                            backgroundColor: primaryBGBlack,
                          );
                          ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                height: 30,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 6),
                                decoration: BoxDecoration(
                                  borderRadius: kradius16,
                                  color: primaryBGG.withOpacity(0.5),
                                ),
                                child: SvgPicture.asset(
                                  AssetImages.copyIcon,
                                  color: kblack,
                                ),
                              ),
                              kheight2,
                              Text(
                                "Copy Code",
                                style: TextStyle(
                                    fontSize: 8,
                                    color: Color(0xff807F7D),
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: -0.2),
                              )
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                );
              }),
    );
  }
}

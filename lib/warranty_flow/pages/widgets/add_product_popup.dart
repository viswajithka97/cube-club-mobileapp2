// ignore_for_file: deprecated_member_use

import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';
import '../../../utils/common_widgets.dart';

void addProductPopup(
  BuildContext context,
) {
  showDialog(
    context: context,
    builder: (BuildContext context) => Dialog(
      // insetPadding: EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
      child: Container(
        // padding: EdgeInsets.all(8),
        width: Get.width,
        decoration: BoxDecoration(
          color: kwhite,
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min, // To make the card compact
            children: [
              GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Icon(Icons.close, color: kblack),
                  ),
                ),
              ),
              // kheight10,
              SvgPicture.asset(
                WarrantyAssets.add_product_popup_icon,
                height: 42,
                width: 42,
              ),
              kheight12,
              const Text(
                'Add Product',
                style: TextStyle(
                  color: Color(0xFF1B1B1B),
                  fontSize: 24,
                  fontStyle: FontStyle.italic,
                  fontFamily: poppinsFont,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.2,
                ),
              ),
              kheight12,
              kheight16,
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color(0xffEDEFF1),
                  ),
                  borderRadius: kradius8,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Select Category",
                      style: TextStyle(
                        color: Color(0xffCCCCC9),
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                    Icon(
                      Icons.keyboard_arrow_down,
                      color: Color(0xff2B2B2B),
                    )
                  ],
                ),
              ),
              kheight16,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // beginer
                ],
              ),
              kheight25,
              PrimaryButton(
                title: "Generate  Workout",
                onTap: () async {
                  Get.back();
                },
              ),
              TextButton(
                  onPressed: () {
                    Get.back();
                  },
                  style: const ButtonStyle(
                    enableFeedback: false,
                    splashFactory: NoSplash.splashFactory,
                  ),
                  child: const Text(
                    "Back",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      letterSpacing: -0.4,
                      fontFamily: "poppins",
                      color: kblack,
                    ),
                  ))
            ],
          ),
        ),
      ),
    ),
  );
}

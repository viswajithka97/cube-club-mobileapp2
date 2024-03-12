import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';
import '../../../utils/common_widgets.dart';

insufficientCoinsPopup({
  required BuildContext context,
}) {
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return InsufficientCoinsPopup();
    },
  );
}

class InsufficientCoinsPopup extends StatelessWidget {
  const InsufficientCoinsPopup({
    Key? key,
  }) : super(key: key);

  dialogContent(BuildContext context) {
    return Container(
      width: Get.width,
      padding: EdgeInsets.only(left: 16, bottom: 16, top: 0),
      decoration: BoxDecoration(
        color: kwhite,
        shape: BoxShape.rectangle,
        borderRadius: kradius12,
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10.0,
            offset: Offset(0.0, 10.0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min, // To make the card compact
        children: [
          Stack(
            children: [
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.only(top: 30.0),
                  child: SvgPicture.asset(
                    WarrantyAssets.insufficientCoins,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Icon(Icons.close)),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(
              right: 16,
            ),
            child: Column(
              children: [
                kheight10,
                Text(
                  'Insufficient Coins',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.80,
                  ),
                ),
                kheight10,
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: SizedBox(
                      width: 291,
                      child: Text(
                        'You din’t have sufficient coins to buy this coupon',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFFA5A5A5),
                          fontSize: 12,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          letterSpacing: -0.24,
                        ),
                      ),
                    )),
                kheight30,
                PrimaryButton(
                  title: "Okay",
                  onTap: () {
                    Get.back();
                  },
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 0.0,
      backgroundColor: Colors.transparent,
      child: dialogContent(context),
    );
  }
}

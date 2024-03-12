import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/asset_images.dart';
import '../../../core/constants.dart';

claimCoinPopup({
  required BuildContext context,
  required String title,
  required String coins,
  required VoidCallback ontap,
}) {
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return ClaimCoinsPopup(
        title: title,
        coins: coins,
        ontap: ontap,
      );
    },
  );
}

class ClaimCoinsPopup extends StatelessWidget {
  final String title;
  final String coins;
  final VoidCallback ontap;
  const ClaimCoinsPopup({
    Key? key,
    required this.title,
    required this.coins,
    required this.ontap,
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
                  child: Image.asset(
                    CouponAssets.claimCoin,
                    height: 137,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: Icon(Icons.close),
                ),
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
                  'Collect Coupon',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.80,
                  ),
                ),
                kheight30,
                GestureDetector(
                  onTap: ontap,
                  child: Container(
                    height: 45,
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: kblack,
                      borderRadius: kradius8,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Spend',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFFF4C430),
                            fontSize: 14,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.56,
                          ),
                        ),
                        kwidth4,
                        Image.asset(
                          AssetImages.coinsIcon,
                          height: 14,
                        ),
                        kwidth4,
                        Text(
                          coins,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFFF4C430),
                            fontSize: 14,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.56,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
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

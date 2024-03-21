import 'package:Dopamine.fit/warranty_flow/model/my_products_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/constants.dart';
import 'common_widgets.dart';

void showWelome_ProductPopup(List<MyproductsModel> myproductsModel) async {
  showDialog(
    context: Get.context!,
    builder: (BuildContext con) {
      return StatefulBuilder(builder: (cont, set) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          elevation: 0.0,
          backgroundColor: Colors.transparent,
          child: Container(
            width: Get.width,
            decoration: BoxDecoration(
              borderRadius: kradius16,
              color: kwhite,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                        onPressed: () {
                          Navigator.of(cont).pop();
                        },
                        icon: Icon(Icons.close))
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        kheight10,
                        Container(
                          height: 150,
                          width: Get.width,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                "images/claim_coins.png",
                              ),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        Text(
                          'You have earned',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF0A0A0A),
                            fontSize: 20,
                            fontStyle: FontStyle.italic,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.80,
                          ),
                        ),
                        kheight5,
                        Text(
                          myproductsModel[0].dopeCoins.toString(),
                          style: TextStyle(
                            color: Color(0xFFFFDF00),
                            fontSize: 48,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.96,
                          ),
                        ),
                        kheight5,
                        Text(
                          'Dopecoins',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0x7F1A1A1A),
                            fontSize: 14,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        kheight10,
                        Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                            ),
                            child: Text(
                              'You can spend your dopecoins to access special deals from our partner fitness brands.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0x7F1A1A1A),
                                fontSize: 12,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                              ),
                            )),
                        kheight30,
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 60),
                          child: PrimaryButton(
                            title: "Start Exploring",
                            onTap: () {
                              Get.back();
                            },
                          ),
                        ),
                        kheight10,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          insetPadding: EdgeInsets.only(
            left: 16,
            right: 16,
            // bottom: 40,
          ),
        );
      });
    },
  );
}

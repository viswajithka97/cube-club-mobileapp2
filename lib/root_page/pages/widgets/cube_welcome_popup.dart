import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/post_activity/pages/widgets/gradient_text.dart';
import 'package:Dopamine.fit/root_page/controller/root_page_controller.dart';
import 'package:Dopamine.fit/warranty_flow/model/my_products_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';
import '../../../utils/common_widgets.dart';

void showWelome_ProductPopup({
  required List<MyproductsModel> myproductsModel,
  required String popupType,
}) async {
  showDialog(
    context: Get.context!,
    builder: (BuildContext con) {
      return StatefulBuilder(builder: (cont, set) {
        final controller = Get.find<RootPageController>();
        final pageController = PageController();
        final model = myproductsModel[0];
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
                        popupType == "cube+welcome"
                            ? SizedBox(
                                height: Get.height / 2.46,
                                width: Get.width,
                                child: PageView(
                                  onPageChanged: (value) {
                                    controller.popupPageIndex.value = value;
                                  },
                                  controller: pageController,
                                  children: [
                                    _CashBackTitleWidget(
                                      title: "Cashback Earned",
                                      imgUrl: model.imgUrl,
                                      productName: model.productName,
                                      coins: model.dopeCoins.toString(),
                                    ),
                                    _CashBackTitleWidget(
                                      title: "Welcome Bonus",
                                      coins: "100",
                                    )
                                  ],
                                ),
                              )
                            : popupType == "product"
                                ? _CashBackTitleWidget(
                                    title: "Cashback Earned",
                                    coins: model.dopeCoins.toString(),
                                    productName: model.productName,
                                    imgUrl: model.imgUrl,
                                  )
                                : _CashBackTitleWidget(
                                    title: "Welcome Earned",
                                    coins: model.dopeCoins.toString(),
                                  ),
                        popupType == "cube+welcome"
                            ? Obx(() {
                                return Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    ...List.generate(
                                      2,
                                      (index) => Container(
                                        height: 4,
                                        width: 42,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(42),
                                          color: index ==
                                                  controller
                                                      .popupPageIndex.value
                                              ? kblack
                                              : Color(0xffCCCCC9),
                                        ),
                                      ),
                                    )
                                  ],
                                );
                              })
                            : SizedBox(),
                        kheight20,
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            "You can spend your dopecoins to access special deals from our partner fitness brands.",
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                              color: kblack.withOpacity(0.5),
                              fontFamily: poppinsFont,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        kheight20,
                        popupType == "cube+welcome"
                            ? Obx(() {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 60),
                                  child: PrimaryButton(
                                    title: popupType == "cube+welcome"
                                        ? controller.popupPageIndex.value == 0
                                            ? "Next "
                                            : "Claim"
                                        : "Claim",
                                    onTap: () {
                                      if (popupType == "cube+welcome") {
                                        if (controller.popupPageIndex.value ==
                                            0) {
                                          pageController.nextPage(
                                              duration:
                                                  Duration(milliseconds: 300),
                                              curve: Curves.easeIn);
                                        } else {
                                          Get.back();
                                        }
                                      } else {
                                        Get.back();
                                      }
                                    },
                                  ),
                                );
                              })
                            : Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 60),
                                child: PrimaryButton(
                                    title: "Claim",
                                    onTap: () {
                                      Get.back();
                                    }),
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

class _CashBackTitleWidget extends StatelessWidget {
  const _CashBackTitleWidget({
    required this.title,
    required this.coins,
    this.imgUrl = "",
    this.productName = "",
  });
  final String title, coins, imgUrl, productName;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        kheight10,
        productName == ""
            ? SvgPicture.asset(
                AssetImages.welcome_coins_icon,
                height: 115,
                width: 175,
              )
            : Image.network(
                imgUrl,
                height: 115,
                width: 175,
              ),
        productName == "" ? SizedBox() : kheight8,
        productName == ""
            ? SizedBox()
            : Text(
                productName,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                  letterSpacing: -0.4,
                  color: kblack,
                  fontFamily: poppinsFont,
                ),
              ),
        kheight12,
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 28,
            letterSpacing: -0.4,
            color: kblack,
            fontStyle: FontStyle.italic,
            fontFamily: poppinsFont,
          ),
        ),
        kheight12,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              AssetImages.coinsIcon,
              height: 36,
              width: 36,
            ),
            kwidth6,
            GradientText(
              text: coins,
            )
          ],
        ),
        Text(
          "Cubecoins",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            fontFamily: poppinsFont,
            color: kblack.withOpacity(0.5),
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }
}

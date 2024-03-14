// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/warranty_flow/controller/cube_warranty_controller.dart';
import 'package:Dopamine.fit/warranty_flow/pages/widgets/qr_scan_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';
import '../../../utils/common_widgets.dart';

void addProductPopup({
  required BuildContext context,
}) {
  final productController = Get.find<CubeWarrantyController>();
  final _formKey = GlobalKey<FormState>();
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

              kheight16,
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        _selectProductSheet(
                            productController.productNameController);
                      },
                      child: CommmonFormFieldWidget(
                        isEnabled: false,
                        controller: productController.productNameController,
                        isRequired: true,
                        title: "Select your Product",
                        isTextBlack: true,
                        hint: "",
                        onChanged: (p0) {
                          // setState(() {});
                        },
                      ),
                    ),
                    kheight12,
                    GetBuilder<CubeWarrantyController>(
                        id: "channel-list",
                        builder: (control) {
                          return CommonDropDownWidget(
                            isRequired: true,
                            title: "Select purchased from",
                            hint: "",
                            onChanged: (value) {
                              productController.channelTextController.text =
                                  value.toString();
                              // setState(() {});
                            },
                            items: productController
                                .channelList.value.purchaseChannel!
                                .map<DropdownMenuItem<String>>((model) {
                              return DropdownMenuItem<String>(
                                value: model.toString(),
                                child: Text(
                                  model.toString(),
                                  style: const TextStyle(
                                    color: Color(0xFF0A0A0A),
                                    fontSize: 14,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w600,
                                    height: 0,
                                  ),
                                ),
                                onTap: () {
                                  productController.channelTextController.text =
                                      model.toString();
                                },
                              );
                            }).toList(),
                          );
                        }),
                  ],
                ),
              ),
              kheight20,

              Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Color(0xffCCCCC9),
                  ),
                  Gap(2),
                  SizedBox(
                    width: Get.width / 2,
                    child: Text(
                      "Scan the QR from the warranty card came along with the product",
                      style: TextStyle(
                        color: Color(0xffCCCCC9),
                        fontFamily: poppinsFont,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.2,
                      ),
                    ),
                  )
                ],
              ),
              kheight20,
              GestureDetector(
                onTap: () async {
                  if (_formKey.currentState!.validate()) {
                    await Get.to(
                      () => QRScanPage(),
                    );
                  }
                },
                child: Container(
                  height: 50,
                  decoration:
                      BoxDecoration(borderRadius: kradius4, color: kblack),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(WarrantyAssets.bar_code_icon),
                      kwidth4,
                      Text(
                        "Scan to verify",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          letterSpacing: -0.4,
                          fontFamily: poppinsFont,
                          color: primaryColor,
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    ),
  );
}

Future<dynamic> _selectProductSheet(TextEditingController textcontroller) {
  final productController = Get.find<CubeWarrantyController>();
  return Get.bottomSheet(
    isScrollControlled: true,
    Container(
      decoration: BoxDecoration(
          color: kwhite,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          )),
      height: Get.height / 1.3,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 17, bottom: 10, left: 16, right: 16),
            child: Container(
              margin: EdgeInsets.only(right: 15),
              height: 53,
              decoration: BoxDecoration(
                color: Color(0xFFF4F4F4),
                borderRadius: BorderRadius.circular(56),
              ),
              child: TextFormField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 24),
                  suffixIcon: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Icon(Icons.search),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                  ),
                  hintText: "Search Products",
                  hintStyle: TextStyle(
                    color: Color(0xFFC9C9C9),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                onChanged: (val) {
                  productController.searchProductListModel =
                      productController.fullProductListModel.where(
                    (u) {
                      return u.productName.toLowerCase().contains(val);
                    },
                  ).toList();
                  productController.update(["viewProducts"]);
                },
              ),
            ),
          ),

          // kheight20,
          Expanded(
            flex: 6,
            child: GetBuilder<CubeWarrantyController>(
                id: "viewProducts",
                builder: (controller) {
                  return ListView.builder(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    itemCount: productController.searchProductListModel.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final model =
                          productController.searchProductListModel[index];
                      return Bounceable(
                        onTap: () {
                          productController.selectedValue.value =
                              model.productName.capitalizeFirst.toString();
                          productController.sku_code.value =
                              productController.fullProductListModel
                                  .firstWhere(
                                    (element) =>
                                        (element.productName).toLowerCase() ==
                                        productController.selectedValue.value
                                            .toString()
                                            .toLowerCase(),
                                  )
                                  .skuCode
                                  .toString();

                          textcontroller.text =
                              productController.selectedValue.value;
                          productController.ean_code.value =
                              productController.fullProductListModel
                                  .firstWhere(
                                    (element) =>
                                        (element.productName).toLowerCase() ==
                                        productController.selectedValue.value
                                            .toString()
                                            .toLowerCase(),
                                  )
                                  .eanCode
                                  .toString();
                          log("message" + productController.sku_code.value);
                          Get.back();
                          productController.update(["viewProducts"]);
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 16),
                                  child:
                                      //  model.imgUrl == ""
                                      //     ? SvgPicture.asset(
                                      //         "images/proof-emptystate.svg",
                                      //         height: 35,
                                      //         width: 35,
                                      //         fit: BoxFit.cover,
                                      //       )
                                      //     :
                                      SizedBox(
                                    height: 60,
                                    width: 60,
                                    child: Image.network(
                                      model.imgUrl.toString(),
                                    ),
                                  ),
                                ),
                                Flexible(
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 12,
                                    ),
                                    child: Text(
                                      model.productName.toString(),
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Divider(),
                          ],
                        ),
                      );
                    },
                  );
                }),
          ),
          kheight10,
        ],
      ),
    ),
  );
}

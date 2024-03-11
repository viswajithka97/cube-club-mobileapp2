import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../core/constants.dart';
import '../../utils/bottom_sheet.dart';
import '../controller/cube_warranty_controller.dart';
import '../model/my_products_model.dart';

// import 'qr_scan_page.dart';
bool isproductsEmpty = true;

class MyProductsPage extends StatefulWidget {
  const MyProductsPage({
    super.key,
  });

  @override
  State<MyProductsPage> createState() => _MyProductsPageState();
}

class _MyProductsPageState extends State<MyProductsPage> {
  final productController = Get.put(CubeWarrantyController());

  @override
  void initState() {
    super.initState();
    productController.getAllProducts();
    productController.getMyProducts();
  }

  String selectedValue = "Select Products";
  String categorySkuCode = "";
  String ean_code = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        backgroundColor: kwhite,
        systemOverlayStyle: appbarCustomOverlay,
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Icon(
            Icons.arrow_back_ios,
            color: primaryBGBlack,
          ),
        ),
        title: Text(
          "My Products",
          style: TextStyle(
            color: primaryBGBlack,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () {
                selectedValue = "Select Products";

                productController.invoicepath.value = "";
                showDialog<String>(
                  context: context,
                  builder: (BuildContext context) => AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    content: Container(
                      height: Get.height / 2.5,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(
                            "images/cube_warranty_icon.svg",
                          ),
                          kheight10,
                          Text(
                            "Claim Warranty",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.48,
                            ),
                          ),
                          kheight25,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Flexible(
                                  child: GestureDetector(
                                onTap: () {
                                  _selectProductSheet();
                                },
                                child: GetBuilder<CubeWarrantyController>(
                                    id: "viewProducts",
                                    builder: (controller) {
                                      return Container(
                                        // width: 237,
                                        height: 62,
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 16),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          color: Color(0xFFF4F4F4),
                                        ),
                                        alignment: Alignment.center,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            SizedBox(
                                              width: Get.width / 2.5,
                                              child: Text(
                                                selectedValue,
                                                style: TextStyle(
                                                  color: selectedValue !=
                                                          "Select Products"
                                                      ? primaryBGBlack
                                                      : Color(0xFFBDBFC1),
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                            const Icon(
                                              Icons.keyboard_arrow_down_sharp,
                                              color: Color(0xFFBDBFC1),
                                              size: 20,
                                            ),
                                          ],
                                        ),
                                      );
                                    }),
                              )),
                              // kwidth20,
                              // GestureDetector(
                              //   onTap: () {
                              //     Get.to(() => QrScanPage(),
                              //         transition: Transition.cupertino);
                              //   },
                              //   child: SvgPicture.asset(
                              //     "images/cube_qr_icon.svg",
                              //   ),
                              // ),
                            ],
                          ),
                          kheight16,
                          GetBuilder<CubeWarrantyController>(
                            id: "id",
                            builder: (controller) {
                              return GestureDetector(
                                onTap: () {
                                  _uploadWidget(
                                    ean_code: ean_code,
                                    productId: 0,
                                    skuCode: categorySkuCode,
                                  );
                                },
                                child: Container(
                                  width: Get.width,
                                  height: 48,
                                  padding: EdgeInsets.symmetric(horizontal: 12),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFFFF3EF),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(
                                        "images/cube-upload-icon.svg",
                                      ),
                                      kwidth6,
                                      productController.invoicepath.value != ""
                                          ? Flexible(
                                              child: Text(
                                                productController.invoiceType
                                                    .toString(),
                                                style: TextStyle(
                                                  fontSize: 12,
                                                ),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            )
                                          : Text.rich(
                                              TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: 'Upload your',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: ' ',
                                                    style: TextStyle(
                                                      color: Color(0xFF1B1B1B),
                                                      fontSize: 14,
                                                      fontFamily: 'Outfit',
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: 'Invoice',
                                                    style: TextStyle(
                                                      color: Color(0xFFFF4A01),
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          kheight16,
                          GetBuilder<CubeWarrantyController>(
                            id: "id",
                            builder: (control) {
                              return GestureDetector(
                                onTap: () {
                                  log("category " + selectedValue.toString());
                                  log("path " +
                                      control.invoicepath.value.toString());
                                  if (selectedValue != "Select Products" &&
                                      control.invoicepath.value != "") {
                                    log("Success" +
                                        control.invoicepath.value.toString());
                                    control.uploadInvoice(
                                        file: control.invoicepath.value,
                                        skuCode: categorySkuCode,
                                        eanCode: ean_code);

                                    Get.back();
                                  }
                                },
                                child: Container(
                                  height: 60,
                                  width: Get.width,
                                  decoration: BoxDecoration(
                                    color: selectedValue != "Select Products" &&
                                            control.invoicepath.value != ""
                                        ? primaryColor
                                        : Color(0xFFAAB1BC),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    'Submit',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              );
                            },
                          )
                        ],
                      ),
                    ),
                  ),
                );
              },
              child: Icon(
                Icons.add,
                color: Colors.black,
              ),
            ),
          )
        ],
      ),
      body: GetBuilder<CubeWarrantyController>(
        builder: (controller) {
          return productController.myproductsModel.isEmpty
              ? Center(
                  child: CircularProgressIndicator.adaptive(),
                )
              : AnimationLimiter(
                  child: ListView.builder(
                      itemCount: productController.myproductsModel.length,
                      itemBuilder: (context, index) {
                        final model = productController.myproductsModel[index];
                        return AnimationConfiguration.staggeredList(
                          position: index,
                          child: SlideAnimation(
                            verticalOffset: 200.0,
                            child: FadeInAnimation(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 10,
                                ),
                                child: SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      Bounceable(
                                        onTap: () {
                                          // Get.to(
                                          //   () => ProductDetailedView(
                                          //       productDetail: model,
                                          //       isOnboard: false),
                                          //   transition: Transition.cupertino,
                                          // );
                                        },
                                        child: _productCardWidget(model),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                );
        },
      ),
    );
  }

  Future<dynamic> _selectProductSheet() {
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
              padding:
                  EdgeInsets.only(top: 17, bottom: 10, left: 16, right: 16),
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
                      child: SvgPicture.asset(
                        "images/search-normal.svg",
                      ),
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
                      itemCount:
                          productController.searchProductListModel.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        final model =
                            productController.searchProductListModel[index];
                        return Bounceable(
                          onTap: () {
                            selectedValue =
                                model.productName.capitalizeFirst.toString();
                            categorySkuCode = productController
                                .fullProductListModel
                                .firstWhere(
                                  (element) =>
                                      (element.productName).toLowerCase() ==
                                      selectedValue.toString().toLowerCase(),
                                )
                                .skuCode
                                .toString();
                            ean_code = productController.fullProductListModel
                                .firstWhere(
                                  (element) =>
                                      (element.productName).toLowerCase() ==
                                      selectedValue.toString().toLowerCase(),
                                )
                                .eanCode
                                .toString();
                            log("message" + categorySkuCode);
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
                                    child: model.imgUrl == ""
                                        ? SvgPicture.asset(
                                            "images/proof-emptystate.svg",
                                            height: 35,
                                            width: 35,
                                            fit: BoxFit.cover,
                                          )
                                        : SizedBox(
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
            // Expanded(
            //   flex: 1,
            //   child: Padding(
            //     padding:
            //         const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            //     child: PrimaryButton(
            //         title: "Done",
            //         onTap: () {
            //           myWorkoutJourneyController.activityType.value = "";
            //           Get.back();
            //         }),
            //   ),
            // ),
            kheight10,
          ],
        ),
      ),
    );
  }

  Container _productCardWidget(MyproductsModel model) {
    return Container(
      width: Get.width,
      height: 103,
      decoration: BoxDecoration(
        color: kwhite,
        borderRadius: BorderRadius.circular(
          12,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Row(
              children: [
                Container(
                  height: 103,
                  width: 25,
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: kblack,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(12),
                      bottomLeft: Radius.circular(12),
                    ),
                  ),
                  child: Image.asset(
                    "images/cube_logo.png",
                  ),
                ),
                kwidth10,
                model.imgUrl == ""
                    ? SvgPicture.asset(
                        "images/proof-emptystate.svg",
                      )
                    : Flexible(
                        child: Image.network(
                          model.imgUrl.toString(),
                          height: 60,
                        ),
                      ),
                kwidth12,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: SizedBox(
                        width: Get.width * 0.55,
                        child: Text(
                          model.productName.toString(),
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                          overflow: TextOverflow.fade,
                        ),
                      ),
                    ),
                    kheight5,
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Warranty status : ',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          TextSpan(
                            text: model.status_details,
                            style: TextStyle(
                              color: model.status_details == "In Warranty"
                                  ? Color(0xff19B500)
                                  : Color(0xFFFF0000),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    )
                  ],
                ),
                kwidth15,
              ],
            ),
          ),
          model.status_details == "In Warranty"
              ? Align(
                  alignment: Alignment.centerRight,
                  child: SvgPicture.asset("images/product-back-icon.svg"),
                )
              : SizedBox()
        ],
      ),
    );
  }

  void _uploadWidget({
    required String skuCode,
    required int productId,
    required String ean_code,
  }) {
    showFloatingModalBottomSheet(
      context: Get.context!,
      builder: (context) => Container(
        height: 180,
        padding: EdgeInsets.symmetric(
          horizontal: 26,
          vertical: 15,
        ),
        decoration: BoxDecoration(
          color: kwhite,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: GridView(
          shrinkWrap: true,
          gridDelegate:
              SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
          children: [
            _uploadOptionsWidget(
              image: "images/gallery_icon.svg",
              ontap: () {
                productController.getFile(
                    filetype: "images",
                    skuCode: skuCode,
                    eanCode: ean_code,
                    productId: productId);
                productController.update();

                Get.back();
              },
              text: 'Gallery',
            ),
            _uploadOptionsWidget(
              image: "images/files_icon.svg",
              ontap: () {
                productController.getFile(
                    filetype: "pdf",
                    skuCode: skuCode,
                    eanCode: ean_code,
                    productId: productId);
                productController.update();

                Get.back();
              },
              text: 'Files',
            ),
            _uploadOptionsWidget(
              image: "images/video_icon.svg",
              ontap: () {
                productController.getFile(
                    filetype: "camera",
                    skuCode: skuCode,
                    eanCode: ean_code,
                    productId: productId);
                productController.update();

                Get.back();
              },
              text: 'Scan',
            ),
          ],
        ),
      ),
    );
  }

  GestureDetector _uploadOptionsWidget({
    required String image,
    required String text,
    required VoidCallback ontap,
  }) {
    return GestureDetector(
      onTap: ontap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: primaryBGG,
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(image, height: 30),
          ),
          kheight5,
          Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 12,
            ),
          )
        ],
      ),
    );
  }
}

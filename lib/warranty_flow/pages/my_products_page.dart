import 'dart:developer';

import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/warranty_flow/pages/widgets/add_product_popup.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../core/constants.dart';
import '../../utils/bottom_sheet.dart';
import '../controller/cube_warranty_controller.dart';
import '../model/my_products_model.dart';
import 'product_detailed_view.dart';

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
                addProductPopup(context);
              },
              child: Icon(
                Icons.add,
                color: kblack,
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
                                          Get.to(
                                            () => ProductDetailedView(
                                                index: index),
                                            transition: Transition.cupertino,
                                          );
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

  Container _productCardWidget(MyproductsModel model) {
    return Container(
      width: Get.width,
      height: 100,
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
                model.imgUrl == ""
                    ? SvgPicture.asset(
                        WarrantyAssets.product_image_empty,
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
                            color: kblack,
                            fontSize: 16,
                            letterSpacing: -0.4,
                            fontWeight: FontWeight.w700,
                          ),
                          overflow: TextOverflow.fade,
                        ),
                      ),
                    ),
                    kheight5,
                    Text(
                      model.status_details,
                      style: TextStyle(
                        color: model.status_details == "In Warranty"
                            ? Color(0xff19B500)
                            : Color(0xFFFF0000),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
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
                  child: Icon(
                    Icons.chevron_right_outlined,
                  ),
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
              image: UploadAssets.gallery_icon,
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
              image: UploadAssets.filesIcon,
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
              image: UploadAssets.cameraIcon,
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

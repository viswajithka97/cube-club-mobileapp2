import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/warranty_flow/pages/widgets/add_product_popup.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../core/constants.dart';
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
                addProductPopup(context: context);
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
}

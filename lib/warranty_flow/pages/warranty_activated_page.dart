import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/utils/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../core/constants.dart';
import '../model/my_products_model.dart';

class WarrantyActivatedPage extends StatefulWidget {
  final MyproductsModel model;
  const WarrantyActivatedPage({
    super.key,
    required this.model,
  });

  @override
  State<WarrantyActivatedPage> createState() => _WarrantyActivatedPageState();
}

class _WarrantyActivatedPageState extends State<WarrantyActivatedPage> {
  final userController = Get.find<UserController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        systemOverlayStyle: appbarCustomOverlay,
        // bottom: PreferredSize(
        //   child: Container(
        //     width: Get.width,
        //     height: 60,
        //     padding: EdgeInsets.all(14),
        //     decoration: BoxDecoration(
        //       color: primaryColor,
        //     ),
        //     child: RotatedBox(
        //       quarterTurns: 1,
        //       child: Image.asset(
        //         "images/cube_logo.png",
        //         color: kblack,
        //       ),
        //     ),
        //   ),
        //   preferredSize: Size.fromHeight(20.0),
        // ),
        backgroundColor: kwhite,
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Icon(
            Icons.arrow_back_ios,
            color: primaryBGBlack,
          ),
        ),
        // title: Text(
        //   "Warranty Claim",
        //   style: TextStyle(
        //     color: primaryBGBlack,
        //   ),
        // ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(
                WarrantyAssets.warrantyActivatedIcon,
                height: 120,
              ),
              kheight25,
              Text(
                'Warranty activated',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontFamily: poppinsFont,
                  fontWeight: FontWeight.w700,
                ),
              ),
              kheight8,
              Text(
                'We’ve sent you warranty details\non your email & WhatsApp',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF999997),
                  fontSize: 12,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                ),
              ),
              kheight30,
              Container(
                decoration: BoxDecoration(
                  color: Color(0xffFCFBF8),
                ),
                child: Column(
                  children: [
                    _productDetailsCard(
                      firstHeading: "Customer name",
                      secondHeading: userController.user.value.firstName!,
                    ),
                    _productDetailsCard(
                      firstHeading: "Customer details",
                      secondHeading: userController.user.value.mobile!,
                    ),
                    _productDetailsCard(
                      firstHeading: "Product details",
                      secondHeading: widget.model.productName.toString(),
                    ),
                    _productDetailsCard(
                      firstHeading: "Validity",
                      secondHeading: "2 years from purchase date",
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.only(top: 16, bottom: 16, right: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  // mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Terms and condition",
                      style: TextStyle(
                        color: Color(0xff2988F6),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        fontFamily: poppinsFont,
                      ),
                    ),
                    Icon(
                      Icons.chevron_right,
                      color: Color(0xff2988F6),
                    ),
                  ],
                ),
              ),
              kheight100,
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        color: kwhite,
        child: PrimaryButton(
          title: "Claim Cashback",
          onTap: () {
            // Get.to(
            //   () => ImgPdfViewPage(
            //     pdfPath: widget.model.invoice.toString(),
            //   ),
            //   transition: Transition.cupertino,
            // );
          },
        ),
      ),
    );
  }

  String _convertToDesiredFormat(String timestamp) {
    DateTime parsedDate = DateTime.parse(timestamp);

    // Set the desired format
    String formattedDate = DateFormat('dd MMM, yyyy hh:mma').format(parsedDate);

    return formattedDate;
  }

  Container _productDetailsCard(
      {required String firstHeading, required String secondHeading}) {
    return Container(
      width: Get.width,
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: Color(0xffFCFBF8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            firstHeading,
            style: TextStyle(
              color: Color(0xFF999997),
              fontSize: 12,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
            ),
          ),
          kheight4,
          Text(
            secondHeading,
            style: TextStyle(
              color: Color(0xFF121212),
              fontSize: 14,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

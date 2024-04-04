import 'dart:developer';

import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/warranty_flow/pages/widgets/workout_suggestion_video_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants.dart';
import '../../home_page/pages/widgets/sliver_custom_widget.dart';
import '../../utils/common_widgets.dart';
import '../controller/cube_warranty_controller.dart';
import 'warranty_activated_page.dart';
import 'widgets/product_video_widget.dart';
import 'widgets/workout_video_player_widget.dart';

class ProductDetailedView extends StatefulWidget {
  final int index;
  const ProductDetailedView({super.key, required this.index});

  @override
  State<ProductDetailedView> createState() => _ProductDetailedViewState();
}

class _ProductDetailedViewState extends State<ProductDetailedView>
    with SingleTickerProviderStateMixin {
  final productController = Get.find<CubeWarrantyController>();
  late TabController _tabController;

  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();

    productController.getProductVideos(
        ean_code: productController.myproductsModel[widget.index].ean_code);
    productController.getWorkoutVideos(
      ean_code: productController.myproductsModel[widget.index].ean_code,
      sku_code: productController.myproductsModel[widget.index].skuCode,
    );
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _selectedIndex = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    productController.workout_video_link = "";
    productController.workoutVideos.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                  systemOverlayStyle: SystemUiOverlayStyle.dark,
                  expandedHeight: 200,
                  backgroundColor: kwhite,
                  pinned: false,
                  centerTitle: false,
                  flexibleSpace: _selectedIndex == 1
                      ? GetBuilder<CubeWarrantyController>(
                          id: "workout_video_play",
                          builder: (controller) {
                            log("update");
                            return productController.workout_video_link.isEmpty
                                ? SizedBox()
                                : VideoPlayerWidget(
                                    videoUrl:
                                        productController.workout_video_link,
                                  );
                          })
                      : Image.network(
                          productController
                              .myproductsModel[widget.index].imgUrl,
                          height: 150,
                        )),
              SliverPersistentHeader(
                delegate: SliverAppBarDelegate(
                  TabBar(
                    overlayColor: const MaterialStatePropertyAll(transparent),
                    enableFeedback: false,
                    controller: _tabController,
                    indicator: const CustomTabIndicator(),
                    labelColor: primaryBGBlack,
                    indicatorColor: kblack,
                    unselectedLabelColor: primaryBGCharcoal,
                    indicatorWeight: 3,
                    unselectedLabelStyle: const TextStyle(
                      color: Color(0xFF6F7379),
                      fontSize: 16,
                      fontFamily: 'poppins',
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.14,
                    ),
                    labelStyle: const TextStyle(
                      color: Color(0xFF222831),
                      fontSize: 16,
                      fontFamily: 'poppins',
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.14,
                    ),
                    tabs: const [
                      Tab(text: "Product"),
                      Tab(text: "Videos"),
                    ],
                  ),
                  height: 50.0,
                  isUnderlined: true,
                ),
                pinned: true,
              ),
            ];
          },
          body: TabBarView(
            controller: _tabController,
            children: [
              ProductVideoWidget(
                model: productController.myproductsModel[widget.index],
              ),
              WorkoutVideoSuggestionPage(),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        margin: EdgeInsets.only(bottom: 18),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: PrimaryButton(
                title: "Download Warranty Doc",
                onTap: () {
                  Get.to(
                      () => WarrantyActivatedPage(
                            model:
                                productController.myproductsModel[widget.index],
                          ),
                      transition: Transition.cupertino);
                },
              ),
            ),
            kwidth10,
            Bounceable(
              onTap: () {
                _launchWhatsapp(
                    productName: productController
                        .myproductsModel[widget.index].productName);
              },
              child: Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: kwhite,
                  border: Border.all(
                    color: kblack,
                  ),
                ),
                padding: EdgeInsets.all(10),
                child: SvgPicture.asset(
                  AssetImages.supportIcon,
                  height: 25,
                  width: 25,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

Future<void> _launchWhatsapp({required String productName}) async {
  // final Uri _url = Uri.parse('https://wa.me/+919137534807');
  final url = Uri.parse('https://wa.me/+919821680525?text=${productName}');
  if (await canLaunchUrl(url)) {
    await launchUrl(url);
  } else {
    throw 'Could not launch $url';
  }
}

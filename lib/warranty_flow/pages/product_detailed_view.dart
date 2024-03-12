import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/warranty_flow/model/my_products_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../core/constants.dart';
import '../../home_page/pages/widgets/sliver_custom_widget.dart';
import '../../utils/common_widgets.dart';
import '../controller/cube_warranty_controller.dart';
import 'warranty_activated_page.dart';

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
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _selectedIndex = _tabController.index;
      });
    });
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
                  expandedHeight: 150,
                  backgroundColor: kwhite,
                  pinned: false,
                  centerTitle: false,
                  flexibleSpace: _selectedIndex == 1
                      ? SizedBox()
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
              onTap: () {},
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

class WorkoutVideoSuggestionPage extends StatelessWidget {
  const WorkoutVideoSuggestionPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(24),
          VideoTileWidget(
            title: "Upper Body",
            ontap: () {},
          ),
          Gap(16),
          VideoTileWidget(
            title: "Upper Body",
            ontap: () {},
          ),
          Gap(16),
          VideoTileWidget(
            title: "Upper Body",
            ontap: () {},
          ),
          Gap(16),
        ],
      ),
    );
  }
}

class VideoTileWidget extends StatelessWidget {
  final String title;
  final VoidCallback ontap;

  const VideoTileWidget({
    super.key,
    required this.title,
    required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: kblack,
            fontSize: 16,
            fontWeight: FontWeight.w700,
            fontFamily: poppinsFont,
            letterSpacing: -0.2,
          ),
        ),
        Gap(12),
        Container(
          width: Get.width,
          height: 92,
          child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => Bounceable(
                    onTap: ontap,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: kradius4,
                        color: kblack.withOpacity(0.8),
                      ),
                      height: 91,
                      width: 163,
                      padding: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            "Bicep Curl",
                            style: TextStyle(
                              color: kwhite,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              letterSpacing: -0.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              separatorBuilder: (context, index) => Gap(8),
              itemCount: 10),
        ),
      ],
    );
  }
}

class ProductVideoWidget extends StatelessWidget {
  final MyproductsModel model;
  ProductVideoWidget({
    super.key,
    required this.model,
  });
  final productController = Get.find<CubeWarrantyController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(24),
            Text(
              model.productName,
              style: TextStyle(
                color: kblack,
                fontSize: 20,
                fontWeight: FontWeight.w700,
                fontFamily: poppinsFont,
                letterSpacing: -0.2,
              ),
            ),
            kheight2,
            Text(
              model.status_details,
              style: TextStyle(
                color: Color(0xff00A911),
                fontSize: 14,
                fontWeight: FontWeight.w600,
                fontFamily: poppinsFont,
                letterSpacing: -0.2,
              ),
            ),
            Gap(20),
            _RowTextWidget(
              title: "FAQ",
              ontap: () {},
              subtitle: "Videos",
              videoOntap: () {},
            ),
            Gap(12),
            _RowTextWidget(
              title: "Demo",
              ontap: () {},
              subtitle: "of the product",
              videoOntap: () {},
            ),
            Gap(12),
            _RowTextWidget(
              title: "Product",
              ontap: () {},
              subtitle: "of the product",
              videoOntap: () {},
              isTitleEnabled: false,
            ),
          ],
        ),
      ),
    );
  }
}

class _RowTextWidget extends StatelessWidget {
  final String title, subtitle;
  final VoidCallback ontap, videoOntap;
  final bool isTitleEnabled;
  const _RowTextWidget({
    required this.title,
    required this.subtitle,
    required this.ontap,
    required this.videoOntap,
    this.isTitleEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: videoOntap,
      child: Column(
        children: [
          Container(
            height: 192,
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: kradius16,
            ),
          ),
          Gap(12),
          !isTitleEnabled
              ? SizedBox()
              : GestureDetector(
                  onTap: ontap,
                  child: SizedBox(
                    width: Get.width,
                    height: 22,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              title,
                              style: TextStyle(
                                color: kblack,
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                fontFamily: poppinsFont,
                                letterSpacing: -0.4,
                              ),
                            ),
                            Gap(4),
                            Text(
                              subtitle,
                              style: TextStyle(
                                color: kblack.withOpacity(0.5),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                fontFamily: poppinsFont,
                                letterSpacing: -0.2,
                              ),
                            ),
                          ],
                        ),
                        Icon(
                          Icons.chevron_right_outlined,
                          size: 35,
                        )
                      ],
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}

import 'package:Dopamine.fit/warranty_flow/pages/widgets/youtube_video_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../core/asset_images.dart';
import '../../../core/constants.dart';
import '../../../utils/common_widgets.dart';
import '../../controller/cube_warranty_controller.dart';
import '../../model/my_products_model.dart';

class ProductVideoWidget extends StatelessWidget {
  final MyproductsModel model;
  ProductVideoWidget({
    super.key,
    required this.model,
  });
  final productController = Get.find<CubeWarrantyController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CubeWarrantyController>(
        id: "videos",
        builder: (controller) {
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
                  productController.containsFAQ == false
                      ? SizedBox()
                      : _RowTextWidget(
                          title: "FAQ",
                          ontap: () {},
                          subtitle: "Videos",
                          videoOntap: () {
                            if (productController.productVideos.isEmpty) {
                              _videoEmptyPopup(context, "FAQ");
                            } else {
                              if (productController.containsFAQ == true) {
                                Get.to(
                                    () => YoutubePlayerWidget(
                                        details: productController.productVideos
                                            .firstWhere(
                                                orElse: () => productController
                                                    .productVideos[0],
                                                (element) =>
                                                    element.videoType ==
                                                    "FAQ")),
                                    transition: Transition.cupertino);
                              } else {
                                _videoEmptyPopup(context, "FAQ");
                              }
                            }
                          },
                          image: WarrantyAssets.faq_video_placeholder,
                        ),
                  Gap(12),
                  productController.containsDemo == false
                      ? SizedBox()
                      : _RowTextWidget(
                          title: "Demo",
                          ontap: () {},
                          subtitle: "of the product",
                          videoOntap: () {
                            if (productController.productVideos.isEmpty) {
                              _videoEmptyPopup(context, "DEMO");
                            } else {
                              if (productController.containsDemo == true) {
                                Get.to(
                                    () => YoutubePlayerWidget(
                                          details: productController
                                              .productVideos
                                              .firstWhere(
                                            orElse: () => productController
                                                .productVideos[0],
                                            (element) =>
                                                element.videoType == "Demo",
                                          ),
                                        ),
                                    transition: Transition.cupertino);
                              } else {
                                _videoEmptyPopup(context, "DEMO");
                              }
                            }
                          },
                          image: WarrantyAssets.demo_video_placeholder,
                        ),
                  Gap(12),
                  productController.containsPromo == false
                      ? SizedBox()
                      : _RowTextWidget(
                          title: "Promo",
                          ontap: () {},
                          subtitle: "of the product",
                          videoOntap: () {
                            if (productController.productVideos.isEmpty) {
                              _videoEmptyPopup(context, "Promo");
                            } else {
                              if (productController.containsPromo == true) {
                                Get.to(
                                  () => YoutubePlayerWidget(
                                      details: productController.productVideos
                                          .firstWhere(
                                              orElse: () => productController
                                                  .productVideos[0],
                                              (element) =>
                                                  element.videoType ==
                                                  "Promo")),
                                  transition: Transition.cupertino,
                                );
                              } else {
                                _videoEmptyPopup(context, "Promo");
                              }
                            }
                          },
                          image: WarrantyAssets.promo_video_placeholder,
                        ),
                ],
              ),
            ),
          );
        });
  }

  Future<dynamic> _videoEmptyPopup(
    BuildContext context,
    String title,
  ) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          elevation: 0.0,
          backgroundColor: Colors.transparent,
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: kwhite,
              borderRadius: kradius8,
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10.0,
                  offset: Offset(0.0, 10.0),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                kheight15,
                SvgPicture.asset(
                  WarrantyAssets.sad_emoji_icon,
                ),
                kheight15,
                Text(
                  "${title} Video",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                kheight10,
                Text(
                  "Videos will soon be available for your viewing pleasure",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),
                kheight30,
                PrimaryButton(
                    title: "Okay",
                    onTap: () {
                      Get.back();
                    })
              ],
            ),
          ),
        );
      },
    );
  }
}

class _RowTextWidget extends StatelessWidget {
  final String title, subtitle, image;
  final VoidCallback ontap, videoOntap;
  // final bool isTitleEnabled;
  const _RowTextWidget({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.ontap,
    required this.videoOntap,
    // this.isTitleEnabled = true,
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
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
              borderRadius: kradius16,
            ),
          ),
          Gap(12),
          // !isTitleEnabled
          //     ? SizedBox()
          //     :
          GestureDetector(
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

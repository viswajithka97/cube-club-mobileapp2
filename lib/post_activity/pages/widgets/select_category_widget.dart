import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';
import '../../controller/activity_controller.dart';

Future<dynamic> selectCategorySheet({
  bool is_selected = false,
  bool is_ai = false,
}) {
  final activityController = Get.find<ActivityController>();
  return Get.bottomSheet(
    isScrollControlled: true,
    enableDrag: is_selected,
    isDismissible: is_selected,
    Container(
      decoration: BoxDecoration(
        color: Color(0xFFF7F7F7),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      height: Get.height / 1.5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16, top: 16),
            child: Text(
              'Select Category',
              style: TextStyle(
                color: Color(0xFF1A1F26),
                fontSize: 28,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.56,
              ),
            ),
          ),
          kheight20,
          // GetBuilder<ActivityController>(
          //     id: "category",
          //     builder: (controller) {
          //       return Padding(
          //         padding: EdgeInsets.symmetric(
          //           horizontal: 17,
          //           vertical: 20,
          //         ),
          //         child: Container(
          //           margin: EdgeInsets.only(right: 15),
          //           height: 53,
          //           decoration: BoxDecoration(
          //             color: Color(0xFFF4F4F4),
          //             borderRadius: BorderRadius.circular(12),
          //             border: Border.all(
          //               color: Color(0xFFC9C9C9),
          //             ),
          //           ),
          //           child: TextFormField(
          //             decoration: InputDecoration(
          //               contentPadding: EdgeInsets.symmetric(horizontal: 24),
          //               suffixIcon: Padding(
          //                 padding: const EdgeInsets.all(15.0),
          //                 child: SvgPicture.asset(
          //                   ActivityAssets.search_icon,
          //                 ),
          //               ),
          //               border: OutlineInputBorder(
          //                 borderSide: BorderSide.none,
          //               ),
          //               hintText: "Search Workouts",
          //               hintStyle: TextStyle(
          //                 color: Color(0xFFC9C9C9),
          //                 fontSize: 16,
          //                 fontWeight: FontWeight.w400,
          //               ),
          //             ),
          //             onChanged: (val) {
          //               controller.searchCategoryList =
          //                   controller.categoryList.where(
          //                 (u) {
          //                   return u.catName.toLowerCase().contains(val);
          //                 },
          //               ).toList();
          //               controller.update();
          //             },
          //           ),
          //         ),
          //       );
          //     }),
          Expanded(
            child: GetBuilder<ActivityController>(
              id: "category",
              builder: (controller) {
                return controller.searchCategoryList.isEmpty
                    ? Center(
                        child: CircularProgressIndicator.adaptive(),
                      )
                    : ListView.builder(
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        itemCount: controller.searchCategoryList.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final model = controller.searchCategoryList[index];
                          return GestureDetector(
                            onTap: () {
                              activityController.getPostId(
                                categoryName: model.catName,
                                categoryId: model.catId,
                              );
                              if (is_ai == false) {
                                controller.getActivityList(
                                    category_id: model.catId);
                                controller.getSubCategoryData(
                                    category_id: model.catId);
                              }

                              controller.selectedCategoryName.value =
                                  model.catName;
                              controller.selectedCategoryId.value = model.catId;
                              Get.back();
                            },
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 12,
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(
                                        width: 300,
                                        child: Text(
                                          "• " + model.catName.toString(),
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w400,
                                            letterSpacing: -0.36,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Divider(),
                              ],
                            ),
                          );
                        },
                      );
              },
            ),
          ),
        ],
      ),
    ),
  );
}

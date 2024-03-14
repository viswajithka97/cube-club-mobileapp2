import 'dart:developer' as dv;
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';

import '../../controllers/user_controller.dart';
import '../../core/constants.dart';
import '../../root_page/pages/root_page.dart';
import '../../utils/common_widgets.dart';

class AddInterestsPage extends StatefulWidget {
  const AddInterestsPage({super.key});

  @override
  State<AddInterestsPage> createState() => _AddInterestsPageState();
}

class _AddInterestsPageState extends State<AddInterestsPage> {
  @override
  void initState() {
    super.initState();
    userController.getCategoryList();
  }

  final userController = Get.find<UserController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const Text(
                "Select Interest",
                style: TextStyle(
                  color: kblack,
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                  fontFamily: "poppins",
                  letterSpacing: -0.4,
                ),
              ),
              kheight16,
              Obx(
                () => userController.isLoading.value
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 150),
                          Center(
                            child: GetPlatform.isAndroid
                                ? const CircularProgressIndicator(
                                    color: primaryColor,
                                  )
                                : const CircularProgressIndicator.adaptive(),
                          ),
                        ],
                      )
                    : GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCountAndCentralizedLastElement(
                          itemCount: userController.categoryList.length,
                          crossAxisSpacing: 6,
                          mainAxisSpacing: 6,
                          crossAxisCount: 2,
                          childAspectRatio: 16 / 6.2,
                        ),
                        shrinkWrap: true,
                        itemCount: userController.categoryList.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              userController.doCategoryMultiSelection(
                                  userController.categoryList[index].categoryId!
                                      .toInt());
                              setState(() {});
                            },
                            child: NewCategoryImageLessWidget(
                              categoryName: userController
                                  .categoryList[index].categoryName
                                  .toString(),
                              isActive: userController.categoryIds.contains(
                                  userController
                                      .categoryList[index].categoryId),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: PrimaryButton(
          title: "Next",
          onTap: () {
            if (userController.categoryIds.isNotEmpty) {
              var payload = {
                "user_id": userController.user.value.userId,
                "type": "customer",
                "api_name": "editProfile",
                "interests": userController.categoryIds,
              };
              dv.log(payload.toString());

              userController.addUserDetails(payload);

              Get.off(
                () => const RootPage(
                  popupType: "welcome",
                ),
                transition: Transition.cupertino,
              );
            } else {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return WarningDialog(
                    description: 'Please select at least one',
                    btnTitle: 'Ok',
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }
}

class NewCategoryImageLessWidget extends StatelessWidget {
  const NewCategoryImageLessWidget({
    super.key,
    required this.categoryName,
    required this.isActive,
  });
  final String categoryName;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: isActive ? null : Border.all(color: const Color(0x330B0B0B)),
        color: isActive == true ? kblack : kwhite,
      ),
      child: Center(
        child: Text(
          categoryName.toString(),
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: isActive ? kwhite : primaryBGBlack,
            fontSize: 16,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

/// A [SliverGridLayout] that provide a way to customize the children geometry.
class SliverGridWithCustomGeometryLayout extends SliverGridRegularTileLayout {
  /// The builder for each child geometry.
  final SliverGridGeometry Function(
    int index,
    SliverGridRegularTileLayout layout,
  ) geometryBuilder;

  const SliverGridWithCustomGeometryLayout({
    required this.geometryBuilder,
    required super.crossAxisCount,
    required super.mainAxisStride,
    required super.crossAxisStride,
    required super.childMainAxisExtent,
    required super.childCrossAxisExtent,
    required super.reverseCrossAxis,
  })  : assert(crossAxisCount > 0),
        assert(mainAxisStride >= 0),
        assert(crossAxisStride >= 0),
        assert(childMainAxisExtent >= 0),
        assert(childCrossAxisExtent >= 0);

  @override
  SliverGridGeometry getGeometryForChildIndex(int index) {
    return geometryBuilder(index, this);
  }
}

/// Creates grid layouts with a fixed number of tiles in the cross axis, such
/// that fhe last element, if the grid item count is odd, is centralized.
class SliverGridDelegateWithFixedCrossAxisCountAndCentralizedLastElement
    extends SliverGridDelegateWithFixedCrossAxisCount {
  /// The total number of itens in the layout.
  final int itemCount;

  SliverGridDelegateWithFixedCrossAxisCountAndCentralizedLastElement({
    required this.itemCount,
    required super.crossAxisCount,
    super.mainAxisSpacing,
    super.crossAxisSpacing,
    super.childAspectRatio,
  })  : assert(itemCount > 0),
        assert(crossAxisCount > 0),
        assert(mainAxisSpacing >= 0),
        assert(crossAxisSpacing >= 0),
        assert(childAspectRatio > 0);

  bool _debugAssertIsValid() {
    assert(crossAxisCount > 0);
    assert(mainAxisSpacing >= 0.0);
    assert(crossAxisSpacing >= 0.0);
    assert(childAspectRatio > 0.0);
    return true;
  }

  @override
  SliverGridLayout getLayout(SliverConstraints constraints) {
    assert(_debugAssertIsValid());
    final usableCrossAxisExtent = max(
      0.0,
      constraints.crossAxisExtent - crossAxisSpacing * (crossAxisCount - 1),
    );
    final childCrossAxisExtent = usableCrossAxisExtent / crossAxisCount;
    final childMainAxisExtent = childCrossAxisExtent / childAspectRatio;
    return SliverGridWithCustomGeometryLayout(
      geometryBuilder: (index, layout) {
        return SliverGridGeometry(
          scrollOffset: (index ~/ crossAxisCount) * layout.mainAxisStride,
          crossAxisOffset: itemCount.isOdd && index == itemCount - 1
              ? layout.crossAxisStride / 2
              : _getOffsetFromStartInCrossAxis(index, layout),
          mainAxisExtent: childMainAxisExtent,
          crossAxisExtent: childCrossAxisExtent,
        );
      },
      crossAxisCount: crossAxisCount,
      mainAxisStride: childMainAxisExtent + mainAxisSpacing,
      crossAxisStride: childCrossAxisExtent + crossAxisSpacing,
      childMainAxisExtent: childMainAxisExtent,
      childCrossAxisExtent: childCrossAxisExtent,
      reverseCrossAxis: axisDirectionIsReversed(constraints.crossAxisDirection),
    );
  }

  double _getOffsetFromStartInCrossAxis(
    int index,
    SliverGridRegularTileLayout layout,
  ) {
    final crossAxisStart = (index % crossAxisCount) * layout.crossAxisStride;

    if (layout.reverseCrossAxis) {
      return crossAxisCount * layout.crossAxisStride -
          crossAxisStart -
          layout.childCrossAxisExtent -
          (layout.crossAxisStride - layout.childCrossAxisExtent);
    }
    return crossAxisStart;
  }
}

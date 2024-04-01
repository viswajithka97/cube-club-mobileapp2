import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:loading_indicator/loading_indicator.dart';

import '../../core/constants.dart';
import '../controller/home_controller.dart';
import 'widgets/feed_ui_widget.dart';

class ClubPostView extends StatefulWidget {
  const ClubPostView({super.key});

  @override
  State<ClubPostView> createState() => _ClubPostViewState();
}

class _ClubPostViewState extends State<ClubPostView> {
  final homeController = Get.find<HomeController>();

  @override
  void initState() {
    super.initState();
    // SchedulerBinding.instance.addPostFrameCallback((timeStamp) {

    if (homeController.clubFeedData.isEmpty) {
      homeController.getClubFeed();
    }
    // });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      id: "club",
      builder: (controller) {
        return RefreshIndicator(
            displacement: 50,
            triggerMode: RefreshIndicatorTriggerMode.anywhere,
            color: primaryColor,
            onRefresh: () async {
              // homeController.isFeedLoading.value = true;
              controller.update(["club"]);
              await Future.delayed(Duration(milliseconds: 300));
              return homeController.getClubFeed();
            },
            child: homeController.isCubeFeedLoading.value == true
                ? Center(
                    child: SizedBox(
                      height: 100,
                      width: 100,
                      child: LoadingIndicator(
                        indicatorType: Indicator.ballClipRotateMultiple,
                        colors: const [primaryColor],
                        strokeWidth: 2,
                        backgroundColor: Colors.transparent,
                        pathBackgroundColor: Colors.black,
                      ),
                    ),
                  )
                : controller.clubFeedData.isEmpty
                    ? Center(
                        child: CircularProgressIndicator.adaptive(),
                      )
                    : AnimationLimiter(
                        child: ListView.separated(
                          padding: EdgeInsets.only(bottom: 70),
                          itemBuilder: (context, index) {
                            final model = controller.clubFeedData[index];
                            return AnimationConfiguration.staggeredList(
                              position: index,
                              child: SlideAnimation(
                                child: FadeInAnimation(
                                  child: Container(
                                    padding: EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                      color: kwhite,
                                    ),
                                    child: FeedUIWidget(
                                      model: model,
                                      is_from: "club",
                                      index: index,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                          separatorBuilder: (context, index) => kheight8,
                          itemCount: controller.clubFeedData.length,
                        ),
                      ));
      },
    );
  }
}

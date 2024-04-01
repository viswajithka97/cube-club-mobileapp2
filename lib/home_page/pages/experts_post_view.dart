import 'package:Dopamine.fit/core/constants.dart';
import 'package:Dopamine.fit/home_page/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:loading_indicator/loading_indicator.dart';

import 'widgets/feed_ui_widget.dart';

class ExpertPostPage extends StatefulWidget {
  const ExpertPostPage({super.key});

  @override
  State<ExpertPostPage> createState() => _ExpertPostPageState();
}

class _ExpertPostPageState extends State<ExpertPostPage> {
  final homeController = Get.find<HomeController>();

  @override
  void initState() {
    super.initState();

    // SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
    //   timeStamp.delay();
    if (homeController.expertFeedData.isEmpty) {
      homeController.getExpertFeed();
    }
    // });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      id: "expert",
      builder: (controller) {
        return RefreshIndicator(
            displacement: 50,
            triggerMode: RefreshIndicatorTriggerMode.anywhere,
            color: primaryColor,
            onRefresh: () async {
              // homeController.isFeedLoading.value = true;
              controller.update(["expert"]);
              await Future.delayed(Duration(milliseconds: 300));
              return homeController.getExpertFeed();
            },
            child: homeController.isFeedLoading.value == true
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
                : controller.expertFeedData.isEmpty
                    ? Center(
                        child: CircularProgressIndicator.adaptive(),
                      )
                    : AnimationLimiter(
                        child: ListView.separated(
                          padding: EdgeInsets.only(bottom: 70),
                          itemBuilder: (context, index) {
                            final model = controller.expertFeedData[index];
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
                                        is_from: "expert",
                                        index: index),
                                  ),
                                ),
                              ),
                            );
                          },
                          separatorBuilder: (context, index) => kheight8,
                          itemCount: controller.expertFeedData.length,
                        ),
                      ));
      },
    );
  }
}

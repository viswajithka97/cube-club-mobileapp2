import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';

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
    homeController.getClubFeed();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      id: "club",
      builder: (controller) {
        return controller.clubFeedData.isEmpty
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
                              is_from: "expert",
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => kheight8,
                  itemCount: controller.clubFeedData.length,
                ),
              );
      },
    );
  }
}

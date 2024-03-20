import 'package:Dopamine.fit/home_page/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';

import '../../core/constants.dart';
import '../../home_page/pages/widgets/feed_ui_widget.dart';

class UserActivityPage extends StatefulWidget {
  const UserActivityPage({super.key});

  @override
  State<UserActivityPage> createState() => _UserActivityPageState();
}

class _UserActivityPageState extends State<UserActivityPage> {
  final homeController = Get.isRegistered<HomeController>()
      ? Get.find<HomeController>()
      : Get.put(HomeController());
  @override
  void initState() {
    super.initState();
    homeController.getMyActivities();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "My Activities",
          style: TextStyle(
            color: kblack,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0.0),
          child: GetBuilder<HomeController>(
            builder: (controller) {
              return controller.myFeedData.isEmpty
                  ? Center(
                      child: CircularProgressIndicator.adaptive(),
                    )
                  : AnimationLimiter(
                      child: ListView.separated(
                        padding: EdgeInsets.only(bottom: 70),
                        itemBuilder: (context, index) {
                          final model = controller.myFeedData[index];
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
                                    is_from: "self",
                                    index: index,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                        separatorBuilder: (context, index) => kheight8,
                        itemCount: controller.myFeedData.length,
                      ),
                    );
            },
          ),
        ),
      ),
    );
  }
}

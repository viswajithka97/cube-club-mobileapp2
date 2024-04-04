import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';
import '../../controller/cube_warranty_controller.dart';
import '../../model/workout_video_model.dart';

class WorkoutVideoSuggestionPage extends StatelessWidget {
  const WorkoutVideoSuggestionPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CubeWarrantyController>(
        id: "workout-videos",
        builder: (controller) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(24),
                Expanded(
                  child: ListView.separated(
                    itemBuilder: (context, index) {
                      final model = controller.workoutVideos[index];
                      return VideoTileWidget(
                          title: model.title!,
                          model: model,
                          controller: controller);
                    },
                    separatorBuilder: (context, index) => Gap(24),
                    itemCount: controller.workoutVideos.length,
                  ),
                ),
                Gap(16),
              ],
            ),
          );
        });
  }
}

class VideoTileWidget extends StatelessWidget {
  final String title;
  final WorkoutVideos model;
  final CubeWarrantyController controller;

  const VideoTileWidget({
    super.key,
    required this.title,
    required this.model,
    required this.controller,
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
            itemBuilder: (context, index) {
              final videoModel = model.videos![index];
              return Bounceable(
                onTap: () {
                  controller.workout_video_link = videoModel.video!;
                  controller.update(["workout_video_play"]);
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: kradius4,
                    color: kblack.withOpacity(0.8),
                    image: DecorationImage(
                      image: NetworkImage(videoModel.thumbnail!),
                    ),
                  ),
                  height: 91,
                  width: 163,
                  child: Stack(
                    children: [
                      Container(
                        width: 163,
                        decoration: BoxDecoration(
                          borderRadius: kradius4,
                          color: kblack.withOpacity(0.5),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                videoModel.activityName!,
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
                      )
                    ],
                  ),
                ),
              );
            },
            separatorBuilder: (context, index) => Gap(8),
            itemCount: model.videos!.length,
          ),
        ),
      ],
    );
  }
}

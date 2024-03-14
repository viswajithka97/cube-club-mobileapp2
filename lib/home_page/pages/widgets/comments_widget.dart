import 'package:Dopamine.fit/core/asset_images.dart';
import 'package:Dopamine.fit/home_page/controller/home_controller.dart';
import 'package:Dopamine.fit/home_page/models/feed_model.dart';
import 'package:Dopamine.fit/profile_page/pages/widgets/profile_picture_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../core/constants.dart';

void commentWidget(
    FeedDataModel model, TextEditingController commentTextController) {
  Get.bottomSheet(Container(
    decoration: BoxDecoration(
      color: kwhite,
      borderRadius: kradius14,
    ),
    padding: EdgeInsets.symmetric(horizontal: 16),
    child: GetBuilder<HomeController>(
      id: "comments",
      builder: (controller) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  margin: EdgeInsets.all(16),
                  height: 5,
                  width: 100,
                  decoration:
                      BoxDecoration(color: kblack, borderRadius: kradius12),
                ),
              ],
            ),
            kheight12,
            Text("Comments",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                )),
            kheight10,
            controller.isCommentLoading == true
                ? SizedBox(
                    height: Get.height / 2.8,
                  )
                : Expanded(
                    // height: Get.height / 2.85,
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ProfilePicWidget(
                              imageUrl: controller
                                  .commentModel[index].userProfileImage,
                              firstLetter: controller
                                  .commentModel[index].firstName[0]
                                  .toString(),
                              height: 18,
                              width: 18,
                            ),
                            kwidth10,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  controller.commentModel[index].firstName
                                      .capitalizeFirst
                                      .toString(),
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                kheight2,
                                SizedBox(
                                  width: 300,
                                  child: Text(
                                    controller.commentModel[index].comment
                                        .toString(),
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                                kheight4,
                                GestureDetector(
                                  onTap: () {
                                    controller.reply_user_name.value =
                                        controller.commentModel[index].firstName
                                            .capitalizeFirst
                                            .toString();
                                    controller.commentId.value = controller
                                        .commentModel[index].commentId;
                                    controller.update();
                                  },
                                  child: Text(
                                    "Reply",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: textColor3,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                kheight10,
                                _viewMoreWidget(controller, index)
                              ],
                            )
                          ],
                        );
                      },
                      separatorBuilder: (context, index) => kheight16,
                      itemCount: controller.commentModel.length,
                    ),
                  ),
            controller.reply_user_name.value != ""
                ? Row(
                    children: [
                      Text("Replying to ${controller.reply_user_name.value}",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: secondaryTextColor,
                          )),
                      IconButton(
                          onPressed: () {
                            controller.commentId.value = 0;
                            controller.reply_user_name.value = "";
                            controller.update();
                          },
                          icon: Icon(
                            Icons.close,
                            color: secondaryTextColor,
                          ))
                    ],
                  )
                : SizedBox(),
            Container(
              decoration: BoxDecoration(
                color: chatFieldColor,
                borderRadius: BorderRadius.circular(36),
              ),
              margin: EdgeInsets.only(bottom: 20),
              child: CupertinoTextField.borderless(
                padding: const EdgeInsets.all(14),
                maxLines: 4,
                minLines: 1,
                controller: commentTextController,
                placeholder: 'Add Comment',
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.unspecified,
                onChanged: (value) {},
                onSubmitted: (value) {},
                suffix: IconButton(
                  onPressed: () {
                    if (commentTextController.text.isNotEmpty) {
                      if (controller.reply_user_name.value != "") {
                        controller.postComment(
                          post_id: model.id!,
                          userId: model.userId!,
                          comment_id: controller.commentId.value,
                          comment: commentTextController.text,
                          isReply: true,
                        );
                      } else {
                        controller.postComment(
                          post_id: model.id!,
                          userId: model.userId!,
                          comment_id: controller.commentId.value,
                          comment: commentTextController.text,
                        );
                      }
                      commentTextController.clear();
                      controller.commentId.value = 0;
                      controller.reply_user_name.value = "";
                    }
                  },
                  icon: SvgPicture.asset(HomePageAssets.comment_send_icon),
                ),
              ),
            ),
          ],
        );
      },
    ),
  ));
}

Widget _viewMoreWidget(HomeController controller, int index) {
  return controller.commentModel[index].nestedComments!.isNotEmpty
      ? Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            controller.commentViewMoreIndex != null &&
                    controller.commentViewMoreIndex == index
                // when pressed view more
                ? SizedBox(
                    width: Get.width / 1.7,
                    child: ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index1) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ProfilePicWidget(
                                imageUrl: controller.commentModel[index]
                                    .nestedComments![index1].userProfileImage,
                                firstLetter: controller.commentModel[index]
                                    .nestedComments![index1].username[0]
                                    .toString(),
                                height: 18,
                                width: 18,
                              ),
                              kwidth10,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    controller
                                        .commentModel[index]
                                        .nestedComments![index1]
                                        .username
                                        .capitalizeFirst
                                        .toString(),
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  kheight2,
                                  Text(
                                    controller
                                        .commentModel[index]
                                        .nestedComments![index1]
                                        .nestedCommentContent
                                        .toString(),
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  kheight4,
                                  GestureDetector(
                                      onTap: () {
                                        controller.reply_user_name.value =
                                            controller
                                                .commentModel[index]
                                                .nestedComments![index1]
                                                .username
                                                .capitalizeFirst
                                                .toString();

                                        controller.commentId.value = controller
                                            .commentModel[index]
                                            .nestedComments![index1]
                                            .nestedCommentId;
                                        controller.update();
                                      },
                                      child: Text("Reply",
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: textColor3,
                                            fontWeight: FontWeight.w600,
                                          ))),
                                  kheight10,
                                ],
                              )
                            ],
                          );
                        },
                        separatorBuilder: (context, index) => kheight16,
                        itemCount: controller
                            .commentModel[index].nestedComments!.length),
                  )
                : SizedBox(),
            GestureDetector(
              onTap: () {
                if (controller.commentViewMoreIndex == index) {
                  controller.commentViewMoreIndex = null;
                  controller.update();
                } else {
                  controller.commentViewMoreIndex = index;
                  controller.update();
                }
              },
              child: Row(
                children: [
                  Container(
                    width: 45,
                    height: 1,
                    color: textColor3,
                  ),
                  kwidth10,
                  Text(
                    controller.commentViewMoreIndex == index
                        ? "Collapse"
                        : "view ${controller.commentModel[index].nestedComments!.length} replies",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: textColor3,
                    ),
                  )
                ],
              ),
            )
          ],
        )
      : SizedBox();
}

import 'dart:convert';
import 'dart:developer';

import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/core/api_end_points/home_end_points.dart';
import 'package:Dopamine.fit/user_activity/controller/user_activity_controller.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../utils/api_services.dart';
import '../models/comments_model.dart';
import '../models/feed_model.dart';
import '../models/leaderboard_model.dart';
import '../models/like_comment_image_model.dart';
import '../models/report_user_model.dart';

class HomeController extends GetxController {
  List<FeedDataModel> clubFeedData = [];
  var commentId = 0.obs;
  var commentModel = <CommentsModel>[];
  //comments
  int? commentViewMoreIndex;

  List<FeedDataModel> expertFeedData = [];
  bool isCommentLoading = false;
  List<LeaderBoardModel> leaderBoardData = [];
  // reply
  var reply_user_name = "".obs;

  var reportUserModel = <ReportUserModel>[].obs;
  // report
  var selectedReasonModel = Reason().obs;

  final userController = Get.find<UserController>();

  // for like , comment, and multiple images

  var postCount = <ImgIndex>[].obs;

  var postCount1 = <ImgIndex>[].obs;

  var isFeedLoading = false.obs;

  var isCubeFeedLoading = false.obs;

  Future getExpertFeed() async {
    try {
      isFeedLoading.value = true;
      final payload = {
        "api_name": "getChatFeed",
        "user_id": userController.user.value.userId.toString(),
        "is_expert": 1,
      };
      log(payload.toString());
      final response = await ApiServices().apiPostMethod(
        apiUrl: HomePageApiEndPoints.getFeedData,
        params: payload,
      );

      if (response != null) {
        final jsonMap = json.decode(response);
        expertFeedData = List<FeedDataModel>.from(
          jsonMap["data"].map(
            (x) => FeedDataModel.fromJson(x),
          ),
        );

        postCount.clear();
        for (var element in expertFeedData) {
          if (element.proofs!.length > 1) {
            postCount.add(ImgIndex(postId: element.id!, index: 0));
          }
        }
        isFeedLoading.value = false;
        update(["expert"]);
        return true;
      }
    } catch (e, stackTrace) {
      log("error in get expert feed $e \n", stackTrace: stackTrace);
    }
  }

  Future getClubFeed() async {
    try {
      isCubeFeedLoading.value = true;
      final payload = {
        "api_name": "getChatFeed",
        "user_id": userController.user.value.userId.toString(),
        "is_expert": 0,
      };
      log(payload.toString());
      final response = await ApiServices().apiPostMethod(
        apiUrl: HomePageApiEndPoints.getFeedData,
        params: payload,
      );

      if (response != null) {
        final jsonMap = json.decode(response);
        clubFeedData = List<FeedDataModel>.from(
          jsonMap["data"].map(
            (x) => FeedDataModel.fromJson(x),
          ),
        );
        postCount1.clear();
        for (var element in clubFeedData) {
          if (element.proofs!.length > 1) {
            postCount1.add(ImgIndex(postId: element.id!, index: 0));
          }
        }
        isCubeFeedLoading.value = false;
        update(["club"]);
        return true;
      }
    } catch (e, stackTrace) {
      log("error in get club feed $e \n", stackTrace: stackTrace);
    }
  }

  likePost({
    required int post_id,
    required int is_liked,
    required int userId,
  }) async {
    try {
      GetStorage getStorage = GetStorage();

      final payload = {
        "api_name": "updatePost",
        "interacted_by": getStorage.read('user_id'),
        "user_id": userId,
        "post_id": post_id,
        "likes": is_liked == 1 ? 0 : 1,
      };
      final response = await ApiServices().apiPostMethod(
        apiUrl: HomePageApiEndPoints.updatePost,
        params: payload,
      );

      if (response != null) {
        log(response.toString());
        getExpertFeed();
        update(["like"]);
        return true;
      }
    } catch (e, stackTrace) {
      log("error while liking post $e\n", stackTrace: stackTrace);
    }
  }

  Future getComments({
    required int post_id,
  }) async {
    isCommentLoading = true;
    final payload = {
      "api_name": "getComments",
      "post_id": post_id,
      "user_id": userController.user.value.userId,
    };

    try {
      log(payload.toString());
      final response = await ApiServices().apiPostMethod(
        apiUrl: HomePageApiEndPoints.getComments,
        params: payload,
      );
      log(response);

      if (response != null) {
        // log("getFeedData" + response.toString());
        final jsonMap = json.decode(response);

        commentModel = List<CommentsModel>.from(
          jsonMap["data"].map(
            (x) => CommentsModel.fromJson(x),
          ),
        );
        isCommentLoading = false;

        update(["comments"]);
        return true;
      }
    } catch (e, stackTrace) {
      log("error while getting comments $e\n", stackTrace: stackTrace);
    }
  }

  postComment({
    required int post_id,
    required int userId,
    required int comment_id,
    required String comment,
    bool isReply = false,
  }) async {
    try {
      GetStorage getStorage = GetStorage();

      final payload = isReply == true
          ? {
              "api_name": "updatePost",
              "interacted_by": getStorage.read('user_id'),
              "user_id": userId,
              "post_id": post_id,
              "comment_id": comment_id,
              "nested_comment": 1,
              "nested_comment_content": comment,
            }
          : {
              "api_name": "updatePost",
              "interacted_by": getStorage.read('user_id'),
              "user_id": userId,
              "post_id": post_id,
              // "comment_id": comment_id,
              "comments": comment,
            };
      log(payload.toString());

      final response = await ApiServices().apiPostMethod(
        apiUrl: HomePageApiEndPoints.updatePost,
        params: payload,
      );

      if (response != null) {
        log(response.toString());
        getComments(post_id: post_id);
        getExpertFeed();
        getClubFeed();
        return true;
      }
    } catch (e, stackTrace) {
      log("error while commenting $e\n", stackTrace: stackTrace);
    }
  }

  Future getLeaderBoardData() async {
    var payload = {
      "api_name": "getLeaderboardStats",
      "user_id": userController.user.value.userId,
    };
    log(payload.toString());
    try {
      final response = await ApiServices().apiPostMethod(
        apiUrl: HomePageApiEndPoints.getLeaderBoardData,
        params: payload,
      );

      if (response != null) {
        final jsonMap = json.decode(response);
        leaderBoardData = List<LeaderBoardModel>.from(
          jsonMap["data"].map(
            (x) => LeaderBoardModel.fromJson(x),
          ),
        );
        update(["leaderboard"]);
      }
    } catch (e, stackTrace) {
      log("error in get leaderboard data $e\n", stackTrace: stackTrace);
    }
  }

  Future fetchReportData() async {
    try {
      GetStorage getStorage = GetStorage();
      final payload = {
        "api_name": "reportHandler",
        "user_id": getStorage.read('user_id'),
        "is_fetch": 1,
      };

      log("fetchReportDataPayload" + payload.toString());
      final response = await ApiServices().apiPostMethod(
        apiUrl: HomePageApiEndPoints.getReportData,
        params: payload,
      );

      if (response != null) {
        log("response_fetchReportData" + response.toString());
        final jsonMap = json.decode(response);
        reportUserModel.value = List<ReportUserModel>.from(
          jsonMap["data"].map(
            (x) => ReportUserModel.fromJson(x),
          ),
        );

        update(["report"]);
        return response;
      }
    } catch (e, stackTrace) {
      log("error in fetchReportData $e\n", stackTrace: stackTrace);
    }
  }

  Future reportPost({
    required int reportReasonId,
    required int postId,
  }) async {
    try {
      final payload = {
        "api_name": "reportHandler",
        "user_id": userController.user.value.userId,
        "report_type": "user",
        "post_id": postId,
        "report_reason": reportReasonId
      };

      log(payload.toString());
      final response = await ApiServices().apiPostMethod(
        apiUrl: HomePageApiEndPoints.sendReport,
        params: payload,
      );

      if (response != null) {
        log("response_reportHandler" + response.toString());

        update();
        return response;
      }
    } catch (e, stackTrace) {
      log("error in sending report $e\n", stackTrace: stackTrace);
    }
  }

  Future hidePost(
      {required int postId,
      required int archUserId,
      required String is_from}) async {
    final payload = {
      "api_name": "deletePost",
      "user_id": userController.user.value.userId,
      "post_id": postId,
      "is_hide": 1,
      "archived_user_id": userController.user.value.userId,
    };
    log(payload.toString());
    final response = await ApiServices().apiPostMethod(
      apiUrl: HomePageApiEndPoints.hidePost,
      params: payload,
    );

    if (response != null) {
      log(response.toString());

      if (is_from == "expert") {
        getExpertFeed();
      } else if (is_from == "club") {
        getClubFeed();
      } else {
        final userActivityController = Get.find<UserActivityController>();
        userActivityController.getMyActivities();
      }
      return true;
    }
  }

  Future deletePost({required int postId, required String is_from}) async {
    try {
      final payload = {
        "api_name": "deletePost",
        "user_id": userController.user.value.userId,
        "post_id": postId,
      };
      log(payload.toString());
      final response = await ApiServices().apiPostMethod(
        apiUrl: HomePageApiEndPoints.deletePost,
        params: payload,
      );

      if (response != null) {
        log(response.toString());

        if (is_from == "expert") {
          getExpertFeed();
        } else {
          getClubFeed();
        }
        return true;
      }
    } catch (e, stackTrace) {
      log("error in deleting post $e\n", stackTrace: stackTrace);
    }
  }

  // for like , comment, and multiple images

  int checkPostIndex(int postId, String is_from) {
    for (var element in is_from == "expert" ? postCount : postCount1) {
      if (element.postId == postId) {
        return element.index;
      }
    }
    return 0;
  }
}

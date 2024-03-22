import 'dart:convert';
import 'dart:developer';

import 'package:Dopamine.fit/controllers/user_controller.dart';
import 'package:Dopamine.fit/core/api_end_points/home_end_points.dart';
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
  List<FeedDataModel> myFeedData = [];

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

  var dropdownValue = 'Last 7 days'.obs;

  List<PostLikedModel> isLikedPostModel = [];
  List<PostLikedModel> isLikedPostModel1 = [];

  Future getExpertFeed({bool isFromLike = false}) async {
    try {
      if (isFromLike == false && expertFeedData.isEmpty) {
        isFeedLoading.value = true;
      }
      isLikedPostModel.clear();
      postCount.clear();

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

        for (var element in expertFeedData) {
          isLikedPostModel.add(PostLikedModel(
            postId: element.id!,
            is_liked: element.isLiked!,
            is_liked_count: element.likes!,
            is_commented: element.isCommented!,
            is_commented_count: element.comments!,
          ));
          if (element.proofs!.length > 1) {
            postCount.add(ImgIndex(postId: element.id!, index: 0));
          }
        }
        if (isFromLike == false) {
          isFeedLoading.value = false;
        }

        update(["expert"]);
        return true;
      }
    } catch (e, stackTrace) {
      log("error in get expert feed $e \n", stackTrace: stackTrace);
    }
  }

  Future getClubFeed({bool isLiked = false}) async {
    try {
      if (isLiked == false && clubFeedData.isEmpty) {
        isCubeFeedLoading.value = true;
      }
      isLikedPostModel1.clear();
      postCount1.clear();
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

        for (var element in clubFeedData) {
          isLikedPostModel1.add(PostLikedModel(
            postId: element.id!,
            is_liked: element.isLiked!,
            is_liked_count: element.likes!,
            is_commented: element.isCommented!,
            is_commented_count: element.comments!,
          ));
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

  Future getMyActivities() async {
    try {
      final payload = {
        "api_name": "getChatFeed",
        "user_id": userController.user.value.userId.toString(),
        "is_selfactivities": 1,
      };
      log(payload.toString());
      final response = await ApiServices().apiPostMethod(
        apiUrl: HomePageApiEndPoints.getFeedData,
        params: payload,
      );

      if (response != null) {
        final jsonMap = json.decode(response);
        myFeedData = List<FeedDataModel>.from(
          jsonMap["data"].map(
            (x) => FeedDataModel.fromJson(x),
          ),
        );
        isLikedPostModel.clear();
        postCount1.clear();
        for (var element in myFeedData) {
          isLikedPostModel.add(PostLikedModel(
            postId: element.id!,
            is_liked: element.isLiked!,
            is_liked_count: element.likes!,
            is_commented: element.isCommented!,
            is_commented_count: element.comments!,
          ));
          if (element.proofs!.length > 1) {
            postCount1.add(ImgIndex(postId: element.id!, index: 0));
          }
        }
        update();
        return true;
      }
    } catch (e, stackTrace) {
      log("error in get my activity feed $e \n", stackTrace: stackTrace);
    }
  }

  likePost({
    required int post_id,
    required int is_liked,
    required int userId,
    required String is_from,
  }) async {
    try {
      log("isliked $is_liked");
      GetStorage getStorage = GetStorage();

      final payload = {
        "api_name": "updatePost",
        "interacted_by": getStorage.read('user_id'),
        "user_id": userId,
        "post_id": post_id,
        "likes": is_liked,
      };

      log("paylod " + payload.toString());
      final response = await ApiServices().apiPostMethod(
        apiUrl: HomePageApiEndPoints.updatePost,
        params: payload,
      );

      if (response != null) {
        log(response.toString());
        // if (is_from == "expert") {
        //   getExpertFeed(isFromLike: true);
        // } else {
        //   getClubFeed(isLiked: true);
        // }
        // update(["expert"]);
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

        final index =
            isLikedPostModel.indexWhere((element) => element.postId == post_id);

        if (index != -1) {
          isLikedPostModel[index].is_commented = 1;

          isLikedPostModel[index].is_commented_count += 1;

          update(["interactions"]);

          update();
        }

        getComments(post_id: post_id);
        return true;
      }
    } catch (e, stackTrace) {
      log("error while commenting $e\n", stackTrace: stackTrace);
    }
  }

  Future getLeaderBoardData({int days = 7, bool is_global = false}) async {
    var payload = is_global
        ? {
            "api_name": "getLeaderboardStats",
            "user_id": userController.user.value.userId,
          }
        : {
            "api_name": "getLeaderboardStats",
            "user_id": userController.user.value.userId,
            "filter": days,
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
        getMyActivities();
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

  String convertMinutesToHours(String time) {
    if (time.isEmpty) {
      return "";
    } else {
      if (time.contains(":")) {
        List<String> parts = time.split(":");

        // Convert to integers
        int hours = int.parse(parts[0]);
        int minutes = int.parse(parts[1]);

        // Ensure that all components are non-negative
        if (hours < 0 || minutes < 0) {
          return "N/A";
        }

        // Display the time
        if (hours > 0 && minutes >= 0) {
          return "${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')} hrs";
        } else if (hours == 0) {
          return "${minutes.toString().padLeft(2, '0')} Mins";
        } else {
          return "N/A";
        }
      } else {
        final minutes = int.parse(time);
        if (minutes < 0) {
          return "Invalid input";
        } else if (minutes < 60) {
          return '${minutes.toString().padLeft(2, '0')} Mins';
        } else {
          int hours = minutes ~/ 60;
          int remainingMinutes = minutes % 60;
          String formattedHours = hours.toString().padLeft(2, '0');
          String formattedMinutes = remainingMinutes.toString().padLeft(2, '0');
          return '$formattedHours:$formattedMinutes hrs';
        }
      }
    }
  }
}

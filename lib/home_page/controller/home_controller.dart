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

class HomeController extends GetxController {
  final userController = Get.find<UserController>();
  List<LeaderBoardModel> leaderBoardData = [];

  List<FeedDataModel> expertFeedData = [];
  List<FeedDataModel> clubFeedData = [];

  var commentModel = <CommentsModel>[];

  bool isCommentLoading = false;

  // reply
  var reply_user_name = "".obs;
  var commentId = 0.obs;
  //comments
  int? commentViewMoreIndex;

  Future getExpertFeed() async {
    try {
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

        update(["expert"]);
        return true;
      }
    } catch (e, stackTrace) {
      log("error in get expert feed $e \n", stackTrace: stackTrace);
    }
  }

  Future getClubFeed() async {
    try {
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
      return true;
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
    } catch (e) {
      log(e.toString());
    }
  }

  postComment({
    required int post_id,
    required int userId,
    required int comment_id,
    required String comment,
    bool isReply = false,
  }) async {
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
    } catch (e) {
      log(e.toString());
    }
  }
}

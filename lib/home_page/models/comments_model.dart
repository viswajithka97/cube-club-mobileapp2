class CommentsModel {
  String comment;
  String username;
  int commentId;
  String firstName;
  int isLiked;
  List<NestedComment>? nestedComments;
  String userProfileImage;

  CommentsModel(
      {this.comment = "",
      this.username = "",
      this.commentId = 0,
      this.firstName = "",
      this.nestedComments,
      this.userProfileImage = "",
      this.isLiked = 0});

  factory CommentsModel.fromJson(Map<String, dynamic> json) => CommentsModel(
        comment: json["comment"] ?? "",
        username: json["username"] ?? "",
        commentId: json["comment_id"] ?? 0,
        firstName: json["first_name"] ?? "",
        isLiked: json["is_liked"] ?? 0,
        nestedComments: json["nested_comments"] == null
            ? []
            : List<NestedComment>.from(
                json["nested_comments"]!.map((x) => NestedComment.fromJson(x))),
        userProfileImage: json["user_profile_image"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "comment": comment,
        "username": username,
        "comment_id": commentId,
        "first_name": firstName,
        "is_liked": isLiked,
        "nested_comments": nestedComments == null
            ? []
            : List<dynamic>.from(nestedComments!.map((x) => x.toJson())),
        "user_profile_image": userProfileImage,
      };
}

class NestedComment {
  String username;
  int nestedCommentId;
  int isLiked;
  String userProfileImage;
  String nestedCommentContent;

  NestedComment({
    this.username = "",
    this.nestedCommentId = 0,
    this.isLiked = 0,
    this.userProfileImage = "",
    this.nestedCommentContent = "",
  });

  factory NestedComment.fromJson(Map<String, dynamic> json) => NestedComment(
        username: json["username"] ?? "",
        nestedCommentId: json["nested_comment_id"] ?? 0,
        isLiked: json["is_liked"] ?? 0,
        userProfileImage: json["user_profile_image"] ?? "",
        nestedCommentContent: json["nested_comment_content"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "username": username,
        "nested_comment_id": nestedCommentId,
        "user_profile_image": userProfileImage,
        "nested_comment_content": nestedCommentContent,
        "is_liked": isLiked,
      };
}

class FeedDataModel {
  String? firstName;
  int? id;
  int? userId;
  int? postType;
  String? category;
  String? description;
  int? likes;
  int? comments;
  String? duration;
  String? skuCode;
  String? productName;
  String? websiteReviewLink;
  String? imgUrl;
  int? isPrivate;
  int? isActive;
  int? isArchived;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? isBanned;
  String? userProfileImg;
  DateTime? postedAt;
  List<Proof>? proofs;
  List<int>? activityIds;
  List<ActivityDetail>? activityDetails;
  int? isLiked;
  int? isCommented;
  List<String>? activityNames;

  FeedDataModel({
    this.firstName,
    this.id,
    this.userId,
    this.postType,
    this.category,
    this.description,
    this.likes,
    this.comments,
    this.duration,
    this.skuCode,
    this.productName,
    this.websiteReviewLink,
    this.imgUrl,
    this.isPrivate,
    this.isActive,
    this.isArchived,
    this.createdAt,
    this.updatedAt,
    this.isBanned,
    this.userProfileImg,
    this.postedAt,
    this.proofs,
    this.activityIds,
    this.activityDetails,
    this.isLiked,
    this.isCommented,
    this.activityNames,
  });

  factory FeedDataModel.fromJson(Map<String, dynamic> json) => FeedDataModel(
        firstName: json["first_name"],
        id: json["id"],
        userId: json["user_id"],
        postType: json["post_type"],
        category: json["category"],
        description: json["description"],
        likes: json["likes"],
        comments: json["comments"],
        duration: json["duration"],
        skuCode: json["SKU_CODE"],
        productName: json["product_name"],
        websiteReviewLink: json["website_review_link"],
        imgUrl: json["img_url"],
        isPrivate: json["is_private"],
        isActive: json["is_active"],
        isArchived: json["is_archived"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        isBanned: json["is_banned"],
        userProfileImg: json["user_profile_img"],
        postedAt: json["posted_at"] == null
            ? null
            : DateTime.parse(json["posted_at"]),
        proofs: json["proofs"] == null
            ? []
            : List<Proof>.from(json["proofs"]!.map((x) => Proof.fromJson(x))),
        activityIds: json["activity_ids"] == null
            ? []
            : List<int>.from(json["activity_ids"]!.map((x) => x)),
        activityDetails: json["activity_details"] == null
            ? []
            : List<ActivityDetail>.from(json["activity_details"]!
                .map((x) => ActivityDetail.fromJson(x))),
        isLiked: json["is_liked"],
        isCommented: json["is_commented"],
        activityNames: json["activity_names"] == null
            ? []
            : List<String>.from(json["activity_names"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "first_name": firstName,
        "id": id,
        "user_id": userId,
        "post_type": postType,
        "category": category,
        "description": description,
        "likes": likes,
        "comments": comments,
        "duration": duration,
        "SKU_CODE": skuCode,
        "product_name": productName,
        "website_review_link": websiteReviewLink,
        "img_url": imgUrl,
        "is_private": isPrivate,
        "is_active": isActive,
        "is_archived": isArchived,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "is_banned": isBanned,
        "user_profile_img": userProfileImg,
        "posted_at": postedAt?.toIso8601String(),
        "proofs": proofs == null
            ? []
            : List<dynamic>.from(proofs!.map((x) => x.toJson())),
        "activity_ids": activityIds == null
            ? []
            : List<dynamic>.from(activityIds!.map((x) => x)),
        "activity_details": activityDetails == null
            ? []
            : List<dynamic>.from(activityDetails!.map((x) => x.toJson())),
        "is_liked": isLiked,
        "is_commented": isCommented,
        "activity_names": activityNames == null
            ? []
            : List<dynamic>.from(activityNames!.map((x) => x)),
      };
}

class ActivityDetail {
  dynamic meal;
  int? reps;
  int? sets;
  String? duraton;
  dynamic portion;
  int? activityId;
  String? timeFormat;
  String? trackingType;
  dynamic calorieBreakdown;

  ActivityDetail({
    this.meal,
    this.reps,
    this.sets,
    this.duraton,
    this.portion,
    this.activityId,
    this.timeFormat,
    this.trackingType,
    this.calorieBreakdown,
  });

  factory ActivityDetail.fromJson(Map<String, dynamic> json) => ActivityDetail(
        meal: json["meal"],
        reps: json["reps"],
        sets: json["sets"],
        duraton: json["duraton"],
        portion: json["portion"],
        activityId: json["activity_id"],
        timeFormat: json["time_format"],
        trackingType: json["tracking_type"],
        calorieBreakdown: json["calorie_breakdown"],
      );

  Map<String, dynamic> toJson() => {
        "meal": meal,
        "reps": reps,
        "sets": sets,
        "duraton": duraton,
        "portion": portion,
        "activity_id": activityId,
        "time_format": timeFormat,
        "tracking_type": trackingType,
        "calorie_breakdown": calorieBreakdown,
      };
}

class Proof {
  String? type;
  String? proof;

  Proof({
    this.type,
    this.proof,
  });

  factory Proof.fromJson(Map<String, dynamic> json) => Proof(
        type: json["type"],
        proof: json["proof"],
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "proof": proof,
      };
}

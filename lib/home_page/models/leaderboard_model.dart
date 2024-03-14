class LeaderBoardModel {
  String? firstName;
  String? userProfileImage;
  int? userId;
  int? totalCoins;
  int? totalActivities;

  LeaderBoardModel({
    this.firstName,
    this.userProfileImage,
    this.userId,
    this.totalCoins,
    this.totalActivities,
  });

  factory LeaderBoardModel.fromJson(Map<String, dynamic> json) =>
      LeaderBoardModel(
        firstName: json["first_name"],
        userProfileImage: json["user_profile_image"],
        userId: json["user_id"],
        totalCoins: json["total_coins"],
        totalActivities: json["total_activities"],
      );

  Map<String, dynamic> toJson() => {
        "first_name": firstName,
        "user_profile_image": userProfileImage,
        "user_id": userId,
        "total_coins": totalCoins,
        "total_activities": totalActivities,
      };
}

class Meta {
  int? total;

  Meta({
    this.total,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "total": total,
      };
}

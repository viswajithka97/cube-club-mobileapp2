class GetActivityList {
  List<ActivityDatum>? activityData;

  GetActivityList({
    this.activityData,
  });

  factory GetActivityList.fromJson(Map<String, dynamic> json) =>
      GetActivityList(
        activityData: json["activity_data"] == null
            ? []
            : List<ActivityDatum>.from(
                json["activity_data"]!.map((x) => ActivityDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "activity_data": activityData == null
            ? []
            : List<dynamic>.from(activityData!.map((x) => x.toJson())),
      };
}

class ActivityDatum {
  int? postId;
  DateTime? createdAt;

  ActivityDatum({
    this.postId,
    this.createdAt,
  });

  factory ActivityDatum.fromJson(Map<String, dynamic> json) => ActivityDatum(
        postId: json["post_id"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "post_id": postId,
        "created_at": createdAt?.toIso8601String(),
      };
}

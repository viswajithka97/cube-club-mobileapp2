class ActivityListModel {
  int activityId;
  String activityName;
  int subCatId;
  String subCatName;

  ActivityListModel({
    this.activityId = 0,
    this.subCatId = 0,
    this.subCatName = "",
    this.activityName = "",
  });

  factory ActivityListModel.fromJson(Map<String, dynamic> json) =>
      ActivityListModel(
        activityId: json["activity_id"] ?? 0,
        subCatId: json["sub_cat_id"] ?? 0,
        activityName: json["activity_name"] ?? "",
        subCatName: json["sub_cat_name"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "activity_id": activityId,
        "sub_cat_id": subCatId,
        "sub_cat_name": subCatName,
        "activity_name": activityName,
      };
}

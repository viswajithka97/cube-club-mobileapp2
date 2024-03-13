class CategoryListModel {
  int catId;
  String catName;
  int steps_per_minute;
  int cals_burnt_per_minute;

  CategoryListModel({
    this.catId = 0,
    this.catName = "",
    this.steps_per_minute = 0,
    this.cals_burnt_per_minute = 0,
  });

  factory CategoryListModel.fromJson(Map<String, dynamic> json) =>
      CategoryListModel(
        catId: json["id"] ?? 0,
        catName: json["name"] ?? "",
        steps_per_minute: json["steps_per_minute"] ?? 0,
        cals_burnt_per_minute: json["cals_burnt_per_minute"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "id": catId,
        "name": catName,
        "steps_per_minute": steps_per_minute,
        "cals_burnt_per_minute": cals_burnt_per_minute,
      };
}

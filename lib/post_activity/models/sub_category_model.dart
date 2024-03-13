class SubCatData {
  int subCatId;
  String subCatName;

  SubCatData({
    this.subCatId = 0,
    this.subCatName = "",
  });

  factory SubCatData.fromJson(Map<String, dynamic> json) => SubCatData(
        subCatId: json["sub_cat_id"] ?? 0,
        subCatName: json["sub_cat_name"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "sub_cat_id": subCatId,
        "sub_cat_name": subCatName,
      };
}

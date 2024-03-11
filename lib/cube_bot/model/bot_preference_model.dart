class BotPrferenceModel {
  int id;
  int userId;
  int squadId;
  String asstName;
  String asstDescription;
  String persTraits;
  DateTime? createdAt;
  DateTime? updatedAt;

  BotPrferenceModel({
    this.id = 0,
    this.userId = 0,
    this.squadId = 0,
    this.asstName = '',
    this.asstDescription = '',
    this.persTraits = '',
    this.createdAt,
    this.updatedAt,
  });

  factory BotPrferenceModel.fromJson(Map<String, dynamic> json) =>
      BotPrferenceModel(
        id: json["id"] ?? 0,
        userId: json["user_id"] ?? 0,
        squadId: json["squad_id"] ?? 0,
        asstName: json["asst_name"] ?? "",
        asstDescription: json["asst_description"] ?? "",
        persTraits: json["pers_traits"] ?? "",
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "squad_id": squadId,
        "asst_name": asstName,
        "asst_description": asstDescription,
        "pers_traits": persTraits,
        "created_at": createdAt!.toIso8601String(),
        "updated_at": updatedAt!.toIso8601String(),
      };
}

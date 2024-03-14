class CoinTrackModel {
  String? category;
  int? totalWorkouts;
  int? coinsChange;
  DateTime? createdAt;

  CoinTrackModel({
    this.category,
    this.totalWorkouts,
    this.coinsChange,
    this.createdAt,
  });

  factory CoinTrackModel.fromJson(Map<String, dynamic> json) => CoinTrackModel(
        category: json["category"],
        totalWorkouts: json["total_workouts"],
        coinsChange: json["coins_change"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "category": category,
        "total_workouts": totalWorkouts,
        "coins_change": coinsChange,
        "created_at": createdAt?.toIso8601String(),
      };
}

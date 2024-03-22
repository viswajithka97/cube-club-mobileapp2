class CompleteWeightDataModel {
  int? id;
  int? userId;
  String? trackerType;
  dynamic trackerUserId;
  dynamic chosenProvider;
  int? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? trackerId;
  dynamic workoutId;
  dynamic activityId;
  dynamic type;
  dynamic providerDate;
  Data? data;
  dynamic steps;
  dynamic breathing;
  dynamic calories;
  dynamic distance;
  dynamic heart;
  dynamic body;
  dynamic oxygenSaturation;
  dynamic sleep;
  dynamic glucose;

  CompleteWeightDataModel({
    this.id,
    this.userId,
    this.trackerType,
    this.trackerUserId,
    this.chosenProvider,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.trackerId,
    this.workoutId,
    this.activityId,
    this.type,
    this.providerDate,
    this.data,
    this.steps,
    this.breathing,
    this.calories,
    this.distance,
    this.heart,
    this.body,
    this.oxygenSaturation,
    this.sleep,
    this.glucose,
  });

  factory CompleteWeightDataModel.fromJson(Map<String, dynamic> json) =>
      CompleteWeightDataModel(
        id: json["id"],
        userId: json["user_id"],
        trackerType: json["tracker_type"],
        trackerUserId: json["tracker_user_id"],
        chosenProvider: json["chosen_provider"],
        isActive: json["is_active"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        trackerId: json["tracker_id"],
        workoutId: json["workout_id"],
        activityId: json["activity_id"],
        type: json["type"],
        providerDate: json["provider_date"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        steps: json["steps"],
        breathing: json["breathing"],
        calories: json["calories"],
        distance: json["distance"],
        heart: json["heart"],
        body: json["body"],
        oxygenSaturation: json["oxygenSaturation"],
        sleep: json["sleep"],
        glucose: json["glucose"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "tracker_type": trackerType,
        "tracker_user_id": trackerUserId,
        "chosen_provider": chosenProvider,
        "is_active": isActive,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "tracker_id": trackerId,
        "workout_id": workoutId,
        "activity_id": activityId,
        "type": type,
        "provider_date": providerDate,
        "data": data?.toJson(),
        "steps": steps,
        "breathing": breathing,
        "calories": calories,
        "distance": distance,
        "heart": heart,
        "body": body,
        "oxygenSaturation": oxygenSaturation,
        "sleep": sleep,
        "glucose": glucose,
      };
}

class Data {
  String? bm;
  String? pp;
  String? bfr;
  String? bmi;
  String? bmr;
  String? rom;
  String? sfr;
  String? uvi;
  String? vwc;
  double? weight;
  dynamic weightUnit;
  String? physicalAge;

  Data({
    this.bm,
    this.pp,
    this.bfr,
    this.bmi,
    this.bmr,
    this.rom,
    this.sfr,
    this.uvi,
    this.vwc,
    this.weight,
    this.weightUnit,
    this.physicalAge,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        bm: json["bm"],
        pp: json["pp"],
        bfr: json["bfr"],
        bmi: json["bmi"],
        bmr: json["bmr"],
        rom: json["rom"],
        sfr: json["sfr"],
        uvi: json["uvi"],
        vwc: json["vwc"],
        weight: json["weight"]?.toDouble(),
        weightUnit: json["weightUnit"],
        physicalAge: json["physicalAge"],
      );

  Map<String, dynamic> toJson() => {
        "bm": bm,
        "pp": pp,
        "bfr": bfr,
        "bmi": bmi,
        "bmr": bmr,
        "rom": rom,
        "sfr": sfr,
        "uvi": uvi,
        "vwc": vwc,
        "weight": weight,
        "weightUnit": weightUnit,
        "physicalAge": physicalAge,
      };
}

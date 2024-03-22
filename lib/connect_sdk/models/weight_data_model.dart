class WeightDataModel {
  String? vwc;
  String? physicalAge;
  String? weightUnit;
  String? rom;
  double? weight;
  String? bmi;
  String? sfr;
  String? uvi;
  String? pp;
  String? bm;
  String? bmr;
  String? bfr;

  WeightDataModel({
    this.vwc,
    this.physicalAge,
    this.weightUnit,
    this.rom,
    this.weight,
    this.bmi,
    this.sfr,
    this.uvi,
    this.pp,
    this.bm,
    this.bmr,
    this.bfr,
  });

  factory WeightDataModel.fromJson(Map<String, dynamic> json) =>
      WeightDataModel(
        vwc: json["vwc"],
        physicalAge: json["physicalAge"],
        weightUnit: json["weightUnit"],
        rom: json["rom"],
        weight: json["weight"]?.toDouble(),
        bmi: json["bmi"],
        sfr: json["sfr"],
        uvi: json["uvi"],
        pp: json["pp"],
        bm: json["bm"],
        bmr: json["bmr"],
        bfr: json["bfr"],
      );

  Map<String, dynamic> toJson() => {
        "vwc": vwc,
        "physicalAge": physicalAge,
        "weightUnit": weightUnit,
        "rom": rom,
        "weight": weight,
        "bmi": bmi,
        "sfr": sfr,
        "uvi": uvi,
        "pp": pp,
        "bm": bm,
        "bmr": bmr,
        "bfr": bfr,
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      "vwc": vwc,
      "physicalAge": physicalAge,
      "weightUnit": weightUnit,
      "rom": rom,
      "weight": weight,
      "bmi": bmi,
      "sfr": sfr,
      "uvi": uvi,
      "pp": pp,
      "bm": bm,
      "bmr": bmr,
      "bfr": bfr,
    };
  }
}

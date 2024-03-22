import 'dart:convert';

class WeightDataAndroidModel {
  final int? weightUnit;
  final int? weight;
  final int? weightDecimal;
  final double? actualWeight;
  final BodyFatData? bodyFatData;

  WeightDataAndroidModel({
    this.weightUnit,
    this.weight,
    this.weightDecimal,
    this.actualWeight,
    this.bodyFatData,
  });

  factory WeightDataAndroidModel.fromJson(Map<String, dynamic> json) {
    return WeightDataAndroidModel(
      weightUnit: json['weightUnit'],
      weight: json['weight'],
      weightDecimal: json['weightDecimal'],
      actualWeight: json['actualWeight'].toDouble(),
      bodyFatData: BodyFatData.fromJson(jsonDecode(json['bodyFatData'])),
    );
  }
}

class BodyFatData {
  final double bfr;
  final double bm;
  final double bmi;
  final int bmr;
  final int bodyAge;
  final double pp;
  final double rom;
  final double sfr;
  final int uvi;
  final double vwc;

  BodyFatData({
    required this.bfr,
    required this.bm,
    required this.bmi,
    required this.bmr,
    required this.bodyAge,
    required this.pp,
    required this.rom,
    required this.sfr,
    required this.uvi,
    required this.vwc,
  });

  factory BodyFatData.fromJson(Map<String, dynamic> json) {
    return BodyFatData(
      bfr: json['bfr'].toDouble(),
      bm: json['bm'].toDouble(),
      bmi: json['bmi'].toDouble(),
      bmr: json['bmr'],
      bodyAge: json['bodyAge'],
      pp: json['pp'].toDouble(),
      rom: json['rom'].toDouble(),
      sfr: json['sfr'].toDouble(),
      uvi: json['uvi'],
      vwc: json['vwc'].toDouble(),
    );
  }
}

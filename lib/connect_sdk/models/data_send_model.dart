// To parse this JSON data, do
//
//     final scaleSendModel = scaleSendModelFromJson(jsonString);

class ScaleSendModel {
  ScaleSendModel({
    required this.age,
    required this.height,
    required this.gender,
  });

  final int age;
  final int gender;
  final int height;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'age': age,
      'height': height,
      'gender': gender,
    };
  }
}

class ReportUserModel {
  int id;
  String name;
  List<Reason>? reasons;

  ReportUserModel({
    this.id = 0,
    this.name = "",
    this.reasons,
  });

  factory ReportUserModel.fromJson(Map<String, dynamic> json) =>
      ReportUserModel(
        id: json["id"] ?? 0,
        name: json["name"] ?? "",
        reasons: json["reasons"] == null
            ? []
            : List<Reason>.from(json["reasons"].map((x) => Reason.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "reasons": List<dynamic>.from(reasons!.map((x) => x.toJson())),
      };
}

class Reason {
  int id;
  String reason;

  Reason({
    this.id = 0,
    this.reason = "",
  });

  factory Reason.fromJson(Map<String, dynamic> json) => Reason(
        id: json["id"],
        reason: json["reason"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "reason": reason,
      };
}

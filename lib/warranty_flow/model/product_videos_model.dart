class ProductVideos {
  int id;
  String eanCode;
  String videoType;
  String link;
  DateTime? createdAt;
  DateTime? updatedAt;

  ProductVideos({
    this.id = 0,
    this.eanCode = "",
    this.videoType = "",
    this.link = "",
    this.createdAt,
    this.updatedAt,
  });

  factory ProductVideos.fromJson(Map<String, dynamic> json) => ProductVideos(
        id: json["id"] ?? 0,
        eanCode: json["ean_code"] ?? "",
        videoType: json["video_type"] ?? "",
        link: json["link"] ?? "",
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "ean_code": eanCode,
        "video_type": videoType,
        "link": link,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

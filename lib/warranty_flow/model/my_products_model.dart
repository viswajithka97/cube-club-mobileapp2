class MyproductsModel {
  int id;
  int? userId;
  int dopeCoins;
  String invoice;
  int isApproved;
  String skuCode;
  String ean_code;
  String createdAt;
  String updatedAt;
  String productName;
  String status_details;
  String imgUrl;
  String description;
  DateTime? expiresOn;

  MyproductsModel({
    this.id = 0,
    this.userId,
    this.invoice = "",
    this.isApproved = 0,
    this.dopeCoins = 0,
    this.skuCode = "",
    this.createdAt = "",
    this.ean_code = "",
    this.updatedAt = "",
    this.productName = "",
    this.imgUrl = "",
    this.status_details = "",
    this.description = "",
    this.expiresOn,
  });

  factory MyproductsModel.fromJson(Map<String, dynamic> json) =>
      MyproductsModel(
        id: json["id"] ?? 0,
        dopeCoins: json["dopecoins"] ?? 0,
        userId: json["user_id"],
        invoice: json["invoice"] ?? "",
        ean_code: json["ean_code"] ?? "",
        isApproved: json["is_approved"] ?? 0,
        status_details: json["status_details"] ?? 0,
        skuCode: json["SKU_code"] ?? "",
        createdAt: json["created_at"] ?? DateTime.now().toString(),
        updatedAt: json["updated_at"] ?? DateTime.now().toString(),
        expiresOn: json["expires_on"] == null
            ? DateTime.now()
            : DateTime.parse(json["expires_on"]),
        productName: json["product_name"] ?? "",
        imgUrl: json["img_url"] ?? "",
        description: json["description"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "invoice": invoice,
        "is_approved": isApproved,
        "SKU_code": skuCode,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "product_name": productName,
        "status_details": status_details,
        "dopecoins": dopeCoins,
        "ean_code": ean_code,
        "expires_on": expiresOn?.toIso8601String(),
        "img_url": imgUrl,
        "description": description,
      };
}

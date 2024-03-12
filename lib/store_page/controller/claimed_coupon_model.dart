class ClaimedCouponModel {
  int? id;
  int? userId;
  String? discountCode;
  String? couponTitle;
  String? status;
  String? productName;
  String? collectionName;
  String? offerType;
  String? offer;
  DateTime? expiryDate;
  DateTime? createdAt;
  DateTime? updatedAt;

  ClaimedCouponModel({
    this.id,
    this.userId,
    this.discountCode,
    this.couponTitle,
    this.status,
    this.productName,
    this.collectionName,
    this.offerType,
    this.offer,
    this.expiryDate,
    this.createdAt,
    this.updatedAt,
  });

  factory ClaimedCouponModel.fromJson(Map<String, dynamic> json) =>
      ClaimedCouponModel(
        id: json["id"],
        userId: json["user_id"],
        discountCode: json["discount_code"],
        couponTitle: json["coupon_title"],
        status: json["status"],
        productName: json["product_name"],
        collectionName: json["collection_name"],
        offerType: json["offer_type"],
        offer: json["offer"],
        expiryDate: json["expiry_date"] == null
            ? null
            : DateTime.parse(json["expiry_date"]),
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "discount_code": discountCode,
        "coupon_title": couponTitle,
        "status": status,
        "product_name": productName,
        "collection_name": collectionName,
        "offer_type": offerType,
        "offer": offer,
        "expiry_date": expiryDate?.toIso8601String(),
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

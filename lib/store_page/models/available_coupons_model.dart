class AvailableCouponsModel {
  int? id;
  String? priceRuleId;
  String? couponCodeId;
  String? couponCode;
  String? collectionName;
  String? productName;
  String? couponTitle;
  DateTime? startDate;
  DateTime? endDate;
  String? offerType;
  String? offer;
  String? customerSelection;
  dynamic prerequisiteCollectionIds;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? redeemValue;

  AvailableCouponsModel({
    this.id,
    this.priceRuleId,
    this.couponCodeId,
    this.couponCode,
    this.collectionName,
    this.productName,
    this.couponTitle,
    this.startDate,
    this.endDate,
    this.offerType,
    this.offer,
    this.customerSelection,
    this.prerequisiteCollectionIds,
    this.createdAt,
    this.updatedAt,
    this.redeemValue,
  });

  factory AvailableCouponsModel.fromJson(Map<String, dynamic> json) =>
      AvailableCouponsModel(
        id: json["id"],
        priceRuleId: json["price_rule_id"],
        couponCodeId: json["coupon_code_id"],
        couponCode: json["coupon_code"],
        collectionName: json["collection_name"],
        productName: json["product_name"],
        couponTitle: json["coupon_title"],
        startDate: json["start_date"] == null
            ? null
            : DateTime.parse(json["start_date"]),
        endDate:
            json["end_date"] == null ? null : DateTime.parse(json["end_date"]),
        offerType: json["offer_type"],
        offer: json["offer"],
        customerSelection: json["customer_selection"],
        prerequisiteCollectionIds: json["prerequisite_collection_ids"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        redeemValue: json["redeem_value"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "price_rule_id": priceRuleId,
        "coupon_code_id": couponCodeId,
        "coupon_code": couponCode,
        "collection_name": collectionName,
        "product_name": productName,
        "coupon_title": couponTitle,
        "start_date": startDate?.toIso8601String(),
        "end_date": endDate?.toIso8601String(),
        "offer_type": offerType,
        "offer": offer,
        "customer_selection": customerSelection,
        "prerequisite_collection_ids": prerequisiteCollectionIds,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "redeem_value": redeemValue,
      };
}

class ProductDetailsModel {
  int? srNo;
  String? category;
  String? subCategory;
  String? productName;
  String? skuCode;
  String? amazonLink;
  String? flatWarranty;
  String? extendedWarranty;
  String? dopQrCodeLink;
  String? qtyOfCardsReqd;
  String? driveLink;
  String? qrCode;
  String? qrCodeLink;
  String? qrCodeName;
  String? imgUrl;
  String? amazonReviewLink;
  String? eanCode;
  int? isActive;
  String? warrantyTenure;
  String? description;
  String? flipkartReviewLink;
  String? tatacliqReviewLink;
  String? swiggyReviewLink;
  String? websiteReviewLink;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? dopecoins;
  String? demo;
  String? promo;
  String? faq;

  ProductDetailsModel({
    this.srNo,
    this.category,
    this.subCategory,
    this.productName,
    this.skuCode,
    this.amazonLink,
    this.flatWarranty,
    this.extendedWarranty,
    this.dopQrCodeLink,
    this.qtyOfCardsReqd,
    this.driveLink,
    this.qrCode,
    this.qrCodeLink,
    this.qrCodeName,
    this.imgUrl,
    this.amazonReviewLink,
    this.eanCode,
    this.isActive,
    this.warrantyTenure,
    this.description,
    this.flipkartReviewLink,
    this.tatacliqReviewLink,
    this.swiggyReviewLink,
    this.websiteReviewLink,
    this.createdAt,
    this.updatedAt,
    this.dopecoins,
    this.demo,
    this.promo,
    this.faq,
  });

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) =>
      ProductDetailsModel(
        srNo: json["Sr_no"],
        category: json["Category"],
        subCategory: json["sub_category"],
        productName: json["product_name"],
        skuCode: json["SKU_code"],
        amazonLink: json["amazon_link"],
        flatWarranty: json["Flat_Warranty"],
        extendedWarranty: json["Extended_Warranty"],
        dopQrCodeLink: json["Dop_Qr_Code_Link"],
        qtyOfCardsReqd: json["Qty_of_Cards_Reqd."],
        driveLink: json["Drive Link"],
        qrCode: json["QR_code"],
        qrCodeLink: json["QR_code_link"],
        qrCodeName: json["QR_code_name"],
        imgUrl: json["img_url"],
        amazonReviewLink: json["amazon_review_link"],
        eanCode: json["ean_code"],
        isActive: json["is_active"],
        warrantyTenure: json["warranty_tenure"],
        description: json["description"],
        flipkartReviewLink: json["flipkart_review_link"],
        tatacliqReviewLink: json["tatacliq_review_link"],
        swiggyReviewLink: json["swiggy_review_link"],
        websiteReviewLink: json["website_review_link"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        dopecoins: json["dopecoins"],
        demo: json["Demo"],
        promo: json["Promo"],
        faq: json["FAQ"],
      );

  Map<String, dynamic> toJson() => {
        "Sr_no": srNo,
        "Category": category,
        "sub_category": subCategory,
        "product_name": productName,
        "SKU_code": skuCode,
        "amazon_link": amazonLink,
        "Flat_Warranty": flatWarranty,
        "Extended_Warranty": extendedWarranty,
        "Dop_Qr_Code_Link": dopQrCodeLink,
        "Qty_of_Cards_Reqd.": qtyOfCardsReqd,
        "Drive Link": driveLink,
        "QR_code": qrCode,
        "QR_code_link": qrCodeLink,
        "QR_code_name": qrCodeName,
        "img_url": imgUrl,
        "amazon_review_link": amazonReviewLink,
        "ean_code": eanCode,
        "is_active": isActive,
        "warranty_tenure": warrantyTenure,
        "description": description,
        "flipkart_review_link": flipkartReviewLink,
        "tatacliq_review_link": tatacliqReviewLink,
        "swiggy_review_link": swiggyReviewLink,
        "website_review_link": websiteReviewLink,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "dopecoins": dopecoins,
        "Demo": demo,
        "Promo": promo,
        "FAQ": faq,
      };
}

class Meta {
  int? total;

  Meta({
    this.total,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "total": total,
      };
}

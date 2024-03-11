class FullProductListModel {
  int srNo;
  String category;
  String subCategory;
  String productName;
  String skuCode;
  String amazonLink;
  String flatWarranty;
  String extendedWarranty;
  String dopQrCodeLink;
  String qtyOfCardsReqd;
  String driveLink;
  String qrCode;
  String qrCodeLink;
  String qrCodeName;
  String imgUrl;
  String eanCode;
  int isActive;

  FullProductListModel({
    this.srNo = 0,
    this.category = "",
    this.subCategory = "",
    this.productName = "",
    this.skuCode = "",
    this.amazonLink = "",
    this.flatWarranty = "",
    this.extendedWarranty = "",
    this.dopQrCodeLink = "",
    this.qtyOfCardsReqd = "",
    this.driveLink = "",
    this.qrCode = "",
    this.qrCodeLink = "",
    this.qrCodeName = "",
    this.imgUrl = "",
    this.eanCode = "",
    this.isActive = 0,
  });

  factory FullProductListModel.fromJson(Map<String, dynamic> json) =>
      FullProductListModel(
        srNo: json["Sr_no"] ?? 0,
        category: json["Category"] ?? "",
        subCategory: json["sub_category"] ?? "",
        productName: json["product_name"] ?? "",
        skuCode: json["SKU_code"] ?? "",
        amazonLink: json["amazon_link"] ?? "",
        flatWarranty: json["Flat_Warranty"] ?? "",
        extendedWarranty: json["Extended_Warranty"] ?? "",
        dopQrCodeLink: json["Dop_Qr_Code_Link"] ?? "",
        qtyOfCardsReqd: json["Qty_of_Cards_Reqd."] ?? "",
        driveLink: json["Drive Link"] ?? "",
        qrCode: json["QR_code"] ?? "",
        qrCodeLink: json["QR_code_link"] ?? "",
        qrCodeName: json["QR_code_name"] ?? "",
        imgUrl: json["img_url"] ?? "",
        eanCode: json["ean_code"] ?? "",
        isActive: json["is_active"] ?? 0,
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
        "ean_code": eanCode,
        "is_active": isActive,
      };
}

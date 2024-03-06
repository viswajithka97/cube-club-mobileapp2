// To parse this JSON data, do
//
//     final userModel = userModelFromJson(jsonString);

import 'dart:convert';

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
  UserModel({
    this.userId,
    this.firstName,
    this.lastName,
    this.email,
    this.mobile,
    this.firebaseId,
    this.isActive,
    this.roleId,
    this.adminTypeId,
    this.username = "",
    this.gender,
    this.dob = "",
    this.isNewuser,
    this.otpVerified,
    this.isClaimed,
    this.centreId,
    this.brandId,
    this.isCustomer,
    this.lastLogin,
    this.category,
    this.tempId,
    this.isKyc,
    this.userProfileImage = "",
    this.expertId,
    this.isInvited,
    this.categoryIds,
    this.inviteLink,
    this.invitesLeft,
    this.customerId,
    this.portfolio,
    this.isWaitlisted,
    this.requestCount,
    this.token,
    this.otherName,
    this.customer_onboard,
    this.expert_onboard,
    this.isVerified,
    this.mySchedule,
    this.myClient,
    this.interests,
    this.customerMyClient,
    this.is_email_visible = 0,
    this.is_location_visible = 0,
    this.is_mobile_visible = 0,
    this.is_onboarded = 0,
    this.is_private = 0,
    this.isCubeCustomer = 0,
    this.loginType = "",
    this.about_me = "",
    this.isDeleted = 0,
    this.default_location = "",
    this.status = "",
    this.totalCoins = 0,
    this.dopescore = 0,
  });

  int? userId;
  String? firstName;
  String? lastName;
  String? email;
  String? mobile;
  String? firebaseId;
  int? isActive;
  int? roleId;
  int? adminTypeId;
  String username;
  String? gender;
  String dob;
  String about_me;
  int? isNewuser;
  int? otpVerified;
  int? isClaimed;
  dynamic centreId;
  dynamic brandId;
  int? isCustomer;
  String? lastLogin;
  String loginType;
  String default_location;
  List<Category>? category;
  int is_mobile_visible;
  int is_private;
  int is_email_visible;
  int is_location_visible;
  int is_onboarded;
  int isCubeCustomer;
  dynamic tempId;
  int? isKyc;
  String userProfileImage;
  int? expertId;
  int? isInvited;
  List<int>? categoryIds;
  List<int>? interests;
  String? inviteLink;
  int? invitesLeft;
  int? customerId;
  List<Portfolio>? portfolio;
  int? isWaitlisted;
  int? requestCount;
  String? token;
  String? otherName;
  int? customer_onboard;
  int? expert_onboard;
  int? isVerified;
  int? mySchedule;
  int? myClient;
  int? customerMyClient;
  int isDeleted;
  String status;
  int totalCoins;
  int dopescore;

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        userId: json["user_id"],
        firstName: json["first_name"] ?? '',
        lastName: json["last_name"] ?? '',
        email: json["email"] ?? "",
        mobile: json["mobile"],
        isDeleted: json["is_deleted"] ?? 0,
        firebaseId: json["firebase_id"],
        isActive: json["is_active"],
        is_email_visible: json["is_email_visible"] ?? 0,
        is_mobile_visible: json["is_mobile_visible"] ?? 0,
        is_location_visible: json["is_location_visible"] ?? 0,
        is_private: json["is_private"] ?? 0,
        roleId: json["role_id"],
        adminTypeId: json["admin_type_id"],
        username: json["username"] ?? "",
        default_location: json["default_location"] ?? "",
        gender: json["gender"],
        dob: json["dob"] ?? "",
        isNewuser: json["is_newuser"],
        otpVerified: json["otp_verified"],
        isClaimed: json["is_claimed"],
        centreId: json["centre_id"],
        brandId: json["brand_id"],
        isCustomer: json["is_customer"],
        is_onboarded: json["is_onboarded"] ?? 0,
        isCubeCustomer: json["is_cube_customer"] ?? 0,
        lastLogin: json["login_type"],
        category: List<Category>.from(
            json["category"].map((x) => Category.fromJson(x))),
        tempId: json["temp_id"],
        isKyc: json["is_kyc"],
        userProfileImage: json["user_profile_image"] ?? "",
        loginType: json["login_type"] ?? "",
        expertId: json["expert_id"],
        isInvited: json["is_invited"],
        categoryIds: List<int>.from(json["category_ids"].map((x) => x)),
        interests: json["interests"] == null
            ? []
            : List<int>.from(json["interests"].map((x) => x)),
        inviteLink: json["invite_link"],
        invitesLeft: json["invites_left"],
        customerId: json["customer_id"],
        portfolio: List<Portfolio>.from(
            json["portfolio"].map((x) => Portfolio.fromJson(x))),
        isWaitlisted: json["is_waitlisted"],
        requestCount: json["request_count"],
        token: json["token"],
        about_me: json["about_me"] ?? "",
        otherName: json["other_name"],
        expert_onboard: json["expert_onboard"],
        customer_onboard: json["customer_onboard"],
        isVerified: json["is_verified"],
        mySchedule: json["my_schedule"],
        status: json["status"] ?? "",
        myClient: json["my_clients"],
        customerMyClient: json["customer_my_clients"],
        totalCoins: json["total_coins"] ?? 0,
        dopescore: json["dopescore"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "user_id": userId,
        "first_name": firstName,
        "last_name": lastName,
        "email": email,
        "mobile": mobile,
        "is_private": is_private,
        "is_mobile_visible": is_mobile_visible,
        "is_email_visible": is_email_visible,
        "is_location_visible": is_location_visible,
        "is_cube_customer": isCubeCustomer,
        "is_onboarded": is_onboarded,
        "firebase_id": firebaseId,
        "is_active": isActive,
        "role_id": roleId,
        "admin_type_id": adminTypeId,
        "username": username,
        "gender": gender,
        "dob": dob,
        "default_location": default_location,
        "about_me": about_me,
        "is_newuser": isNewuser,
        "otp_verified": otpVerified,
        "is_claimed": isClaimed,
        "centre_id": centreId,
        "brand_id": brandId,
        "is_customer": isCustomer,
        "category": List<dynamic>.from(category!.map((x) => x.toJson())),
        "temp_id": tempId,
        "is_kyc": isKyc,
        "user_profile_image": userProfileImage,
        "expert_id": expertId,
        "is_invited": isInvited,
        "category_ids": List<dynamic>.from(categoryIds!.map((x) => x)),
        "interests": interests == null
            ? []
            : List<dynamic>.from(interests!.map((x) => x)),
        "invite_link": inviteLink,
        "invites_left": invitesLeft,
        "customer_id": customerId,
        "portfolio": List<dynamic>.from(portfolio!.map((x) => x.toJson())),
        "is_waitlisted": isWaitlisted,
        "request_count": requestCount,
        "token": token,
        "other_name": otherName,
        "customer_onboard": customer_onboard,
        "expert_onboard": expert_onboard,
        "is_verified": isVerified,
        "my_schedule": mySchedule,
        "is_deleted": isDeleted,
        "my_clients": myClient,
        "status": status,
        "customer_my_clients": customerMyClient,
        "login_type": loginType,
        "total_coins": totalCoins,
        "dopescore": dopescore,
      };
}

class Category {
  Category({
    this.categoryId,
    this.imageActive,
    this.categoryName,
    this.imageInactive,
    this.isService,
  });

  int? categoryId;
  String? imageActive;
  String? categoryName;
  String? imageInactive;
  int? isService;

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        categoryId: json["category_id"],
        imageActive: json["image_active"],
        categoryName: json["category_name"],
        imageInactive: json["image_inactive"],
        isService: json["is_service"],
      );

  Map<String, dynamic> toJson() => {
        "category_id": categoryId,
        "image_active": imageActive,
        "category_name": categoryName,
        "image_inactive": imageInactive,
        "is_service": isService
      };
}

class Portfolio {
  Portfolio({
    this.url,
    this.mediaType,
    this.portfolioId,
    this.portfolioType,
  });

  String? url;
  String? mediaType;
  int? portfolioId;
  String? portfolioType;

  factory Portfolio.fromJson(Map<String, dynamic> json) => Portfolio(
        url: json["url"],
        mediaType: json["media_type"],
        portfolioId: json["portfolio_id"],
        portfolioType: json["portfolio_type"],
      );

  Map<String, dynamic> toJson() => {
        "url": url,
        "media_type": mediaType,
        "portfolio_id": portfolioId,
        "portfolio_type": portfolioType,
      };
}

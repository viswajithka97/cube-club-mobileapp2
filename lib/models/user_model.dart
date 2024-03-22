class UserModel {
  int? userId;
  String? firstName;
  int? isCubeCustomer;
  String? email;
  int? isMobileVisible;
  int? isPrivate;
  String? mobile;
  int? isEmailVisible;
  int? isActive;
  int? roleId;
  String height;
  String weight;
  String? username;
  String? gender;
  String? dob;
  int? age;
  int? isNewuser;
  int? otpVerified;
  String? loginType;
  String? lastLogin;
  int? isDeleted;
  int? totalCoins;
  dynamic status;
  List<int>? interests;
  List<Category>? category;
  int? isLocationVisible;
  String? aboutMe;
  String? defaultLocation;
  int? onboardingStep;
  dynamic tempId;
  String? userProfileImage;
  int? dopescore;
  String? token;

  UserModel(
      {this.userId,
      this.firstName,
      this.isCubeCustomer,
      this.email,
      this.isMobileVisible,
      this.isPrivate,
      this.mobile,
      this.isEmailVisible,
      this.isActive,
      this.roleId,
      this.username,
      this.gender,
      this.dob,
      this.isNewuser,
      this.otpVerified,
      this.loginType,
      this.lastLogin,
      this.isDeleted,
      this.totalCoins,
      this.status,
      this.interests,
      this.category,
      this.isLocationVisible,
      this.aboutMe,
      this.defaultLocation,
      this.onboardingStep,
      this.tempId,
      this.userProfileImage,
      this.dopescore,
      this.token,
      this.height = "",
      this.weight = "",
      this.age = 0});

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        userId: json["user_id"],
        firstName: json["first_name"],
        isCubeCustomer: json["is_cube_customer"],
        email: json["email"],
        isMobileVisible: json["is_mobile_visible"],
        isPrivate: json["is_private"],
        mobile: json["mobile"],
        isEmailVisible: json["is_email_visible"],
        isActive: json["is_active"],
        roleId: json["role_id"],
        username: json["username"],
        gender: json["gender"],
        dob: json["dob"],
        isNewuser: json["is_newuser"],
        otpVerified: json["otp_verified"],
        loginType: json["login_type"],
        lastLogin: json["last_login"],
        isDeleted: json["is_deleted"],
        totalCoins: json["total_coins"],
        age: json["age"] ?? 0,
        status: json["status"],
        height: json["height"] == null ? "" : json["height"].toString(),
        weight: json["weight"] == null ? "" : json["weight"].toString(),
        interests: json["interests"] == null
            ? []
            : List<int>.from(json["interests"]!.map((x) => x)),
        category: json["category"] == null
            ? []
            : List<Category>.from(
                json["category"].map((x) => Category.fromJson(x))),
        isLocationVisible: json["is_location_visible"],
        aboutMe: json["about_me"],
        defaultLocation: json["default_location"],
        onboardingStep: json["onboarding_step"],
        tempId: json["temp_id"],
        userProfileImage: json["user_profile_image"],
        dopescore: json["dopescore"],
        token: json["token"],
      );

  Map<String, dynamic> toJson() => {
        "user_id": userId,
        "first_name": firstName,
        "is_cube_customer": isCubeCustomer,
        "email": email,
        "age": age,
        "is_mobile_visible": isMobileVisible,
        "is_private": isPrivate,
        "mobile": mobile,
        "is_email_visible": isEmailVisible,
        "is_active": isActive,
        "role_id": roleId,
        "username": username,
        "gender": gender,
        "dob": dob,
        "is_newuser": isNewuser,
        "otp_verified": otpVerified,
        "login_type": loginType,
        "last_login": lastLogin,
        "is_deleted": isDeleted,
        "total_coins": totalCoins,
        "status": status,
        "height": height,
        "weight": weight,
        "interests": interests == null
            ? []
            : List<dynamic>.from(interests!.map((x) => x)),
        "category": category == null
            ? []
            : List<dynamic>.from(category!.map((x) => x.toJson())),
        "is_location_visible": isLocationVisible,
        "about_me": aboutMe,
        "default_location": defaultLocation,
        "onboarding_step": onboardingStep,
        "temp_id": tempId,
        "user_profile_image": userProfileImage,
        "dopescore": dopescore,
        "token": token,
      };
}

class Category {
  int? categoryId;
  String? imageActive;
  String? categoryName;
  String? imageInactive;

  Category({
    this.categoryId,
    this.imageActive,
    this.categoryName,
    this.imageInactive,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        categoryId: json["category_id"],
        imageActive: json["image_active"] ?? "",
        categoryName: json["category_name"],
        imageInactive: json["image_inactive"],
      );

  Map<String, dynamic> toJson() => {
        "category_id": categoryId,
        "image_active": imageActive,
        "category_name": categoryName,
        "image_inactive": imageInactive,
      };
}

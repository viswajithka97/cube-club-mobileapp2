class CategoryListModel {
  int? categoryId;
  String? categoryName;
  String? categoryDescription;
  int? adminTypeId;
  String? activeIcon;
  String? inactiveIcon;
  String? createdAt;
  String? updatedAt;

  CategoryListModel({
    this.categoryId,
    this.categoryName,
    this.categoryDescription,
    this.adminTypeId,
    this.activeIcon,
    this.inactiveIcon,
    this.createdAt,
    this.updatedAt,
  });

  factory CategoryListModel.fromJson(Map<String, dynamic> json) {
    return CategoryListModel(
      categoryId: json['category_id'] as int?,
      categoryName: json['category_name'] as String?,
      categoryDescription: json['category_description'] as String?,
      adminTypeId: json['admin_type_id'] as int?,
      activeIcon: json['active_icon'] as String?,
      inactiveIcon: json['inactive_icon'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'category_id': categoryId,
        'category_name': categoryName,
        'category_description': categoryDescription,
        'admin_type_id': adminTypeId,
        'active_icon': activeIcon,
        'inactive_icon': inactiveIcon,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}

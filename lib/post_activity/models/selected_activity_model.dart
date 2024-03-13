class SelectedNutritionModel {
  String meal;
  String portion;

  SelectedNutritionModel({
    this.meal = "",
    this.portion = "",
  });
}

class SelectedActivityModel {
  int categoryId;
  String categoryName;
  String categoryImage;
  int activityId;
  String activityName;
  int reps;
  int sets;
  String selectedTime;
  String timeFormat;
  String trackingType;
  String completedStatus;
  int isWorkoutCompleted;
  int mealCount;

  SelectedActivityModel({
    this.categoryId = 0,
    this.categoryName = "",
    this.categoryImage = "",
    this.activityId = 0,
    this.activityName = "",
    this.reps = 0,
    this.sets = 0,
    this.selectedTime = "",
    this.timeFormat = "",
    this.completedStatus = "",
    this.mealCount = 0,
    this.trackingType = "",
    this.isWorkoutCompleted = 0,
  });

  factory SelectedActivityModel.fromJson(Map<String, dynamic> json) =>
      SelectedActivityModel(
        categoryId: json["category_id"] ?? 0,
        categoryName: json["category_name"] ?? "",
        activityId: json["activity_id"] ?? 0,
        activityName: json["activity_name"] ?? "",
        trackingType: json["tracking_type"] ?? "",
        sets: json["sets"] ?? 0,
        reps: json["reps"] ?? 0,
        selectedTime: json["time"] == null ? "0" : json["time"].toString(),
        timeFormat: json["time_format"] ?? "",
      );

  Map<String, dynamic> toJson() {
    return {
      'category_id': categoryId,
      'category_name': categoryName,
      'category_image': categoryImage,
      'activity_id': activityId,
      'activity_name': activityName,
      'reps': reps,
      'sets': sets,
      'time': selectedTime,
      'time_format': timeFormat,
      'tracking_type': trackingType,
      'completed_status': completedStatus,
      'is_workout_completed': isWorkoutCompleted,
    };
  }
}

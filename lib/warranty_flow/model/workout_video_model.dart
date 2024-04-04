class WorkoutVideos {
  String? title;
  List<Video>? videos;

  WorkoutVideos({
    this.title,
    this.videos,
  });

  factory WorkoutVideos.fromJson(Map<String, dynamic> json) => WorkoutVideos(
        title: json["title"],
        videos: json["videos"] == null
            ? []
            : List<Video>.from(json["videos"]!.map((x) => Video.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "videos": videos == null
            ? []
            : List<dynamic>.from(videos!.map((x) => x.toJson())),
      };
}

class Video {
  String? activityName;
  String? video;
  String? thumbnail;

  Video({
    this.activityName,
    this.video,
    this.thumbnail,
  });

  factory Video.fromJson(Map<String, dynamic> json) => Video(
        activityName: json["activity_name"],
        video: json["video"],
        thumbnail: json["thumbnail"],
      );

  Map<String, dynamic> toJson() => {
        "activity_name": activityName,
        "video": video,
        "thumbnail": thumbnail,
      };
}

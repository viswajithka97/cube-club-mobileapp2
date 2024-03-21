class ImgIndex {
  final int postId;
  final int index;

  ImgIndex({this.postId = 0, this.index = 0});
}

class PostLikedModel {
  int postId;
  int is_liked;
  int is_liked_count;
  int is_commented;
  int is_commented_count;

  PostLikedModel({
    this.postId = 0,
    this.is_liked = 0,
    this.is_liked_count = 0,
    this.is_commented = 0,
    this.is_commented_count = 0,
  });
}

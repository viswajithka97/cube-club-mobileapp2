class ImgIndex {
  final int postId;
  final int index;

  ImgIndex({required this.postId, required this.index});
}

class PostLikedModel {
  int postId;
  int is_liked;
  int is_liked_count;
  int is_commented;
  int is_commented_count;

  PostLikedModel({
    required this.postId,
    required this.is_liked,
    required this.is_liked_count,
    required this.is_commented,
    required this.is_commented_count,
  });
}

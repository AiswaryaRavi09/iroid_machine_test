class Designer {
  final String name;
  final String designation;
  final String imageUrl;
  final bool hasFollowButton;
  final bool hasLikeButton;
  final bool hasShareButton;
  final bool viewMore;
  final bool isFollowing;

  Designer({
    required this.name,
    required this.designation,
    required this.imageUrl,
    required this.hasFollowButton,
    required this.hasLikeButton,
    required this.hasShareButton,
    required this.viewMore,
    this.isFollowing = false,
  });

  factory Designer.fromJson(Map<String, dynamic> json) {
    return Designer(
      name: json['name'] ?? '',
      designation: json['designation'] ?? '',
      imageUrl: json['image'] ?? '',
      hasFollowButton: json['has_follow_button'] ?? false,
      hasLikeButton: json['has_like_button'] ?? false,
      hasShareButton: json['has_share_button'] ?? false,
      viewMore: json['view_more'] ?? false,
      isFollowing: json['has_follow_button'] ?? false,
    );
  }
}

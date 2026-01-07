class Banner {
  final String id;
  final String title;
  final String subtitle;
  final String image;

  Banner({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  factory Banner.fromJson(Map<String, dynamic> json) {
    return Banner(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      image: json['image'] ?? '',
    );
  }
}

class TravelPost {
  final String? id;
  final String? userId;
  final String title;
  final String location;
  final String description;
  final String imageUrl;
  final DateTime createdAt;
   bool likes;

  TravelPost({
     this.id,
      this.userId,
    required this.title,
    required this.location,
    required this.description,
    required this.imageUrl,
    required this.createdAt,
    this.likes = false,
  });

  factory TravelPost.fromMap(Map<String, dynamic> map) {
    return TravelPost(
      id: map['id'] ?? '',
      userId: map['user_id'],
      title: map['title'] ?? '',
      location: map['location'] ?? '',
      description: map['description'] ?? '',
      imageUrl: map['image_url'] ?? '',
      createdAt: map['created_at'] != null 
          ? DateTime.parse(map['created_at'])
          : DateTime.now(),
      likes: map['is_favorited'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'user_id':userId,
      'location': location,
      'description': description,
      'image_url': imageUrl,
      'created_at': createdAt.toIso8601String(),
      'is_favorited': likes,
    };
  }
}
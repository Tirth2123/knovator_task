import 'dart:convert';

class Post {
  final int id;
  final int userId;
  final String title;
  final String body;
  bool isRead;

  Post({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    this.isRead = false,
  });

  factory Post.fromMap(Map<String, dynamic> m) {
    return Post(
      id: m['id'] as int,
      userId: m['userId'] as int,
      title: m['title'] as String,
      body: m['body'] as String,
      isRead: m['isRead'] == true || m['isRead'] == 'true' ? true : false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'body': body,
      'isRead': isRead,
    };
  }

  String toJson() => json.encode(toMap());

  factory Post.fromJson(String source) => Post.fromMap(json.decode(source) as Map<String, dynamic>);
}

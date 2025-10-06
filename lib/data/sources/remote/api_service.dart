import 'package:dio/dio.dart';
import 'package:knovator_task/data/models/post.dart';

class ApiService {
  final Dio dio;
  ApiService(this.dio);

  Future<List<Post>> fetchPosts() async {
    final r = await dio.get('/posts');
    final data = r.data as List;
    return data.map((e) => Post.fromMap(Map<String, dynamic>.from(e))).toList();
  }

  Future<Post> fetchPostById(int postId) async {
    final r = await dio.get('/posts/$postId');
    return Post.fromMap(Map<String, dynamic>.from(r.data));
  }
}

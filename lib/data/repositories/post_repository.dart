import 'package:knovator_task/data/models/post.dart';
import 'package:knovator_task/data/sources/local/local_storage.dart';
import 'package:knovator_task/data/sources/remote/api_service.dart';

class PostRepository {
  final ApiService apiService;
  final LocalStorage localStorage;

  PostRepository({required this.apiService, required this.localStorage});

  /// Return local cached data immediately, then try to fetch fresh data.
  List<Post> getCachedPosts() => localStorage.loadCachedPosts();

  Future<List<Post>> fetchAndCachePosts() async {
    final posts = await apiService.fetchPosts();
    // keep read flags if any exist in cache
    final cached = getCachedPosts();
    final readIds = cached.where((p) => p.isRead).map((p) => p.id).toSet();
    for (var p in posts) {
      if (readIds.contains(p.id)) p.isRead = true;
    }
    await localStorage.cachePosts(posts);
    return posts;
  }

  Future<Post> fetchPostDetail(int id) async {
    // For simplicity always fetch detail from API
    return await apiService.fetchPostById(id);
  }

  Future<void> markRead(int id) async {
    // mark in local cache
    await localStorage.markPostRead(id);
  }
}

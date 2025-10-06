import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:knovator_task/data/models/post.dart';

class LocalStorage {
  static const _postsKey = 'cached_posts';
  final SharedPreferences _prefs;

  LocalStorage._(this._prefs);

  static Future<LocalStorage> create() async {
    final prefs = await SharedPreferences.getInstance();
    return LocalStorage._(prefs);
  }

  Future<void> cachePosts(List<Post> posts) async {
    final list = posts.map((p) => json.encode(p.toMap())).toList();
    await _prefs.setStringList(_postsKey, list);
  }

  List<Post> loadCachedPosts() {
    final list = _prefs.getStringList(_postsKey);
    if (list == null) return [];
    return list.map((s) => Post.fromJson(s)).toList();
  }

  Future<void> markPostRead(int id) async {
    final posts = loadCachedPosts();
    final idx = posts.indexWhere((p) => p.id == id);
    if (idx >= 0) {
      posts[idx].isRead = true;
      await cachePosts(posts);
    }
  }
}

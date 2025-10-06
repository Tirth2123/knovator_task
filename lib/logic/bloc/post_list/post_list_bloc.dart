import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:knovator_task/data/models/post.dart';
import 'package:knovator_task/data/repositories/post_repository.dart';
import 'post_list_event.dart';
import 'post_list_state.dart';

class PostListBloc extends Bloc<PostListEvent, PostListState> {
  final PostRepository postRepository;

  PostListBloc(this.postRepository) : super(PostListInitial()) {
    on<PostListRequested>(_onRequested);
    on<PostMarkedRead>(_onMarkedRead);
    on<PostListRefreshed>(_onRefreshed);
  }

  Future<void> _onRequested(PostListRequested event, Emitter<PostListState> emit) async {
    // Immediately load cached posts (if any)
    final cached = postRepository.getCachedPosts();
    if (cached.isNotEmpty) {
      emit(PostListLoadSuccess(cached));
    } else {
      emit(PostListLoadInProgress());
    }

    try {
      final fresh = await postRepository.fetchAndCachePosts();
      emit(PostListLoadSuccess(fresh));
    } catch (e) {
      if (cached.isNotEmpty) {
        // already showing cached, show a snackbar in UI if needed
      } else {
        emit(PostListLoadFailure('Could not fetch posts: $e'));
      }
    }
  }

  Future<void> _onMarkedRead(PostMarkedRead event, Emitter<PostListState> emit) async {
    try {
      await postRepository.markRead(event.id);
      final posts = postRepository.getCachedPosts();
      emit(PostListLoadSuccess(posts));
    } catch (e) {
      // keep current state and perhaps surface error in UI
      final current = state;
      if (current is PostListLoadSuccess) {
        emit(current);
      } else {
        emit(PostListLoadFailure('Could not mark read: $e'));
      }
    }
  }

  Future<void> _onRefreshed(PostListRefreshed event, Emitter<PostListState> emit) async {
    emit(PostListLoadInProgress());
    try {
      final fresh = await postRepository.fetchAndCachePosts();
      emit(PostListLoadSuccess(fresh));
    } catch (e) {
      emit(PostListLoadFailure('Refresh failed: $e'));
    }
  }
}

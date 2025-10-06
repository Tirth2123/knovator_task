import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:knovator_task/data/repositories/post_repository.dart';
import 'post_detail_event.dart';
import 'post_detail_state.dart';

class PostDetailBloc extends Bloc<PostDetailEvent, PostDetailState> {
  final PostRepository postRepository;
  PostDetailBloc(this.postRepository) : super(PostDetailInitial()) {
    on<PostDetailRequested>(_onRequested);
  }

  Future<void> _onRequested(PostDetailRequested event, Emitter<PostDetailState> emit) async {
    emit(PostDetailLoadInProgress());
    try {
      final post = await postRepository.fetchPostDetail(event.id);
      emit(PostDetailLoadSuccess(post));
    } catch (e) {
      emit(PostDetailLoadFailure('Could not load post: $e'));
    }
  }
}

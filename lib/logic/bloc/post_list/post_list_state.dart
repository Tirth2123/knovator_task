import 'package:equatable/equatable.dart';
import 'package:knovator_task/data/models/post.dart';

abstract class PostListState extends Equatable {
  const PostListState();

  @override
  List<Object?> get props => [];
}

class PostListInitial extends PostListState {}

class PostListLoadInProgress extends PostListState {}

class PostListLoadSuccess extends PostListState {
  final List<Post> posts;
  const PostListLoadSuccess(this.posts);

  @override
  List<Object?> get props => [posts];
}

class PostListLoadFailure extends PostListState {
  final String message;
  const PostListLoadFailure(this.message);

  @override
  List<Object?> get props => [message];
}

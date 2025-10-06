import 'package:equatable/equatable.dart';
import 'package:knovator_task/data/models/post.dart';

abstract class PostDetailState extends Equatable {
  const PostDetailState();

  @override
  List<Object?> get props => [];
}

class PostDetailInitial extends PostDetailState {}

class PostDetailLoadInProgress extends PostDetailState {}

class PostDetailLoadSuccess extends PostDetailState {
  final Post post;
  const PostDetailLoadSuccess(this.post);

  @override
  List<Object?> get props => [post];
}

class PostDetailLoadFailure extends PostDetailState {
  final String message;
  const PostDetailLoadFailure(this.message);

  @override
  List<Object?> get props => [message];
}

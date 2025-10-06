import 'package:equatable/equatable.dart';

abstract class PostListEvent extends Equatable {
  const PostListEvent();
  @override
  List<Object?> get props => [];
}

class PostListRequested extends PostListEvent {}

class PostMarkedRead extends PostListEvent {
  final int id;
  const PostMarkedRead(this.id);
  @override
  List<Object?> get props => [id];
}

class PostListRefreshed extends PostListEvent {}

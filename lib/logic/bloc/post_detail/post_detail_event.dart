import 'package:equatable/equatable.dart';

abstract class PostDetailEvent extends Equatable {
  const PostDetailEvent();
  @override
  List<Object?> get props => [];
}

class PostDetailRequested extends PostDetailEvent {
  final int id;
  const PostDetailRequested(this.id);
  @override
  List<Object?> get props => [id];
}

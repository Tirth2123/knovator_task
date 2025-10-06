import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:knovator_task/data/repositories/post_repository.dart';
import 'package:knovator_task/logic/bloc/post_detail/post_detail_bloc.dart';
import 'package:knovator_task/logic/bloc/post_detail/post_detail_event.dart';
import 'package:knovator_task/logic/bloc/post_detail/post_detail_state.dart';

import '../../core/utils/injector.dart';

class PostDetailScreen extends StatelessWidget {
  final int postId;
  const PostDetailScreen({super.key, required this.postId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PostDetailBloc(injector.postRepository)..add(PostDetailRequested(postId)),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Post Detail'),
        ),
        body: SafeArea(
          child: BlocBuilder<PostDetailBloc, PostDetailState>(
            builder: (context, state) {
              if (state is PostDetailLoadInProgress) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is PostDetailLoadSuccess) {
                final post = state.post;
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(post.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Text(post.body, style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                );
              } else if (state is PostDetailLoadFailure) {
                return Center(child: Text('Error: ${state.message}'));
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}

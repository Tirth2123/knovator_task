import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:knovator_task/logic/bloc/post_list/post_list_bloc.dart';
import 'package:knovator_task/logic/bloc/post_list/post_list_event.dart';
import 'package:knovator_task/logic/bloc/post_list/post_list_state.dart';
import 'package:knovator_task/presentation/screens/post_detail_screen.dart';
import 'package:knovator_task/presentation/widgets/post_item.dart';
import 'package:knovator_task/logic/bloc/post_detail/post_detail_bloc.dart';
import 'package:knovator_task/logic/bloc/post_detail/post_detail_event.dart';

import '../../core/utils/injector.dart';

class PostListScreen extends StatelessWidget {
  const PostListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<PostListBloc>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts'),
        animateColor: false,
        actions: [
          IconButton(
            onPressed: () => bloc.add(PostListRefreshed()),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: BlocConsumer<PostListBloc, PostListState>(
          listener: (context, state) {
            if (state is PostListLoadFailure) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            if (state is PostListLoadInProgress) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is PostListLoadSuccess) {
              final posts = state.posts;
              if (posts.isEmpty) {
                return const Center(child: Text('No posts found'));
              }
              return RefreshIndicator(
                onRefresh: () async => bloc.add(PostListRefreshed()),
                child: ListView.separated(
                  itemCount: posts.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 4),
                  itemBuilder: (context, index) {
                    final post = posts[index];
                    return InkWell(
                      onTap: () {
                        bloc.add(PostMarkedRead(post.id));
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => BlocProvider(
                              create: (_) =>
                                  PostDetailBloc(injector.postRepository)
                                    ..add(PostDetailRequested(post.id)),
                              child: PostDetailScreen(postId: post.id),
                            ),
                          ),
                        );
                      },
                      child: PostItem(post: post),
                    );
                  },
                ),
              );
            } else if (state is PostListLoadFailure) {
              return Center(child: Text('Error: ${state.message}'));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

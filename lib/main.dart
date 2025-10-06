import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:knovator_task/logic/bloc/post_list/post_list_bloc.dart';
import 'package:knovator_task/logic/bloc/post_list/post_list_event.dart';
import 'package:knovator_task/presentation/screens/post_list_screen.dart';

import 'core/utils/injector.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Knovator Posts',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: BlocProvider(
        create: (_) =>
        PostListBloc(injector.postRepository)..add(PostListRequested()),
        child: const PostListScreen(),
      ),
    );
  }
}

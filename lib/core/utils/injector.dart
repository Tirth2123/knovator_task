import 'package:dio/dio.dart';

import '../../data/repositories/post_repository.dart';
import '../../data/sources/local/local_storage.dart';
import '../../data/sources/remote/api_service.dart';

class _Injector {
  late final Dio dio;
  late final ApiService apiService;
  late final LocalStorage localStorage;
  late final PostRepository postRepository;
}

final injector = _Injector();

Future<void> setupDependencies() async {
  injector.dio = Dio(BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com'));
  injector.apiService = ApiService(injector.dio);
  injector.localStorage = await LocalStorage.create();
  injector.postRepository = PostRepository(apiService: injector.apiService, localStorage: injector.localStorage);
}

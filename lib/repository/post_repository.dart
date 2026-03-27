// ─── STEP 2 : REPOSITORY ─────────────────────────────────────────────────────
// Hits GET https://dummyjson.com/users?limit=20 with Dio.
// Response shape: { "users": [...], "total": 208, "skip": 0, "limit": 20 }
// We unwrap the "users" key and yield a Stream<List<UserModel>>.

import 'package:dio/dio.dart';
import '../model/post_model.dart';

class PostRepository {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: 'https://dummyjson.com'),
  );

  Stream<List<UserModel>> fetchPosts() async* {
    // ① Response root is a Map, not a raw array — use Map<String, dynamic>
    final response = await _dio.get<Map<String, dynamic>>(
      '/users',
      queryParameters: {'limit': 25},
    );

    // ② Extract the "users" array from the wrapper object
    final rawList = response.data?['users'] as List<dynamic>? ?? [];

    final users = rawList
        .map((json) => UserModel.fromJson(json as Map<String, dynamic>))
        .toList();

    yield users; // StreamProvider → AsyncData<List<UserModel>>
  }
}

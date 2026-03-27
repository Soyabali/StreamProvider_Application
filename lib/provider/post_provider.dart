// ─── STEP 3 : STREAM PROVIDER ────────────────────────────────────────────────
// This is the ONLY Riverpod-specific file.
//
//  • StreamProvider listens to a Stream and converts each emission into
//    an AsyncValue:
//      AsyncLoading  → stream has not emitted yet
//      AsyncData     → stream emitted a value
//      AsyncError    → stream threw an error
//
//  • The UI just watches this provider and reacts to the AsyncValue state.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/post_model.dart';        // UserModel
import '../repository/post_repository.dart';

// ① Creates and caches one PostRepository instance.
final postRepositoryProvider = Provider<PostRepository>(
  (ref) => PostRepository(),
);

// ② StreamProvider<List<UserModel>> — Riverpod wraps each stream event
//    in AsyncValue: AsyncLoading → AsyncData → AsyncError
final postStreamProvider = StreamProvider<List<UserModel>>((ref) {
  final repository = ref.watch(postRepositoryProvider);
  return repository.fetchPosts();
});

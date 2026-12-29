import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/posts.dart';
import '../services/posts.dart';

part 'post_list.g.dart';

@riverpod
class PostList extends _$PostList {
  String? _feedType;
  final postServices = PostsService();
  @override
  Future<List<Post>> build(String feedType) async {
    _feedType = feedType;
    try {
      final response = await postServices.fetchPosts(
        feedType: _feedType ?? PostsFeedType.timeline,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> toggleLike(Post post) async {
    final originalState = state;
    final postList = state.valueOrNull;
    if (postList == null) return;

    state = AsyncValue.data(
      postList.map((p) {
        if (p.id == post.id) {
          return p.copyWith(
            isLiked: !p.isLiked,
            receivedLikeCounts:
                p.isLiked ? p.receivedLikeCounts - 1 : p.receivedLikeCounts + 1,
          );
        }
        return p;
      }).toList(),
    );

    try {
      if (post.isLiked) {
        await postServices.unlikePost(post.id);
      } else {
        await postServices.likePost(post.id);
      }
    } catch (e) {
      state = originalState;
    }
  }
}
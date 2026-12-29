import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../components/bottom_bar.dart';
import '../components/floating_action_button.dart';
import '../components/post_tile.dart';
import '../providers/post_list.dart';
import '../services/posts.dart';

class LikePostPage extends ConsumerWidget {
  const LikePostPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncLikedPosts = ref.watch(postListProvider(PostsFeedType.likes));

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 5.0,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(postListProvider(PostsFeedType.likes));
        },
        child: asyncLikedPosts.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Center(child: Text('エラー: $err')),
          data: (posts) {
            final likedPosts = posts.where((p) => p.isLiked).toList();
            if (likedPosts.isEmpty) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.only(top: 20),
                  child: Text('いいねした投稿がありません', style: TextStyle(fontSize: 18)),
                ),
              );
            }
            return ListView.builder(
              itemCount: likedPosts.length,
              itemBuilder: (context, index) {
                return PostTile(
                  post: likedPosts[index],
                  feedType: PostsFeedType.likes,
                );
              },
            );
          },
        ),
      ),
      bottomNavigationBar:
          const CustomBottomBar(currentIndex: BottomBarIndex.likePost),
      floatingActionButton: const CustomFloatingActionButton(),
    );
  }
}
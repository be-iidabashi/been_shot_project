import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../routes.dart';

class CustomBottomBar extends StatelessWidget {
  const CustomBottomBar({super.key, required this.currentIndex});
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    void changePage(BuildContext context, int index) {
      final route = switch (index) {
        BottomBarIndex.home => Routes.home,
        BottomBarIndex.likePost => Routes.likePost,
        _ => throw Exception('Invalid index: $index'),
      };
      context.replace(route);
    }

    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) => changePage(context, index),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite),
          label: 'Favorites',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_circle),
          label: 'Mypage',
        ),
      ],
    );
  }
}

class BottomBarIndex {
  static const int home = 0;
  static const int likePost = 1;
  static const int myPage = 2;
}
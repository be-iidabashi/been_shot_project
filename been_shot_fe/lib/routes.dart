import 'package:flutter/material.dart'; 
import 'package:go_router/go_router.dart';

import 'screens/home.dart';
import 'screens/like_post.dart';
import 'screens/loading.dart';
import 'screens/login.dart';
import 'screens/post_form.dart';
import 'screens/signup.dart'; 

abstract class Routes {
  static const login = '/login';
  static const signup = '/signup';
  static const home = '/home';
  static const loading = '/loading';
  static const postCreate = '/post/create';
  static const likePost = '/post/like';
}

final routes = <GoRoute>[
  GoRoute(
    path: Routes.login,
    builder: (ctx, state) => const LoginPage(),
  ),
  GoRoute(
    path: Routes.signup,
    builder: (ctx, state) => const SignupPage(),
  ),
  GoRoute(
    path: Routes.home,
    pageBuilder: (context, state) {
      return const NoTransitionPage(child: HomePage());
    },
  ),
  GoRoute(
    path: Routes.loading,
    builder: (ctx, state) => const LoadingPage(),
  ),
  GoRoute(
    path: Routes.postCreate,
    pageBuilder: (ctx, state) => const MaterialPage(
      fullscreenDialog: true,
      child: PostFormPage(),
    ),
  ),
  GoRoute(
    path: '${Routes.postCreate}/:postId',
    pageBuilder: (ctx, state) => MaterialPage(
      fullscreenDialog: true,
      child: PostFormPage(
        postId: int.parse(state.pathParameters['postId']!),
      ),
    ),
  ),
  GoRoute(
    path: Routes.likePost,
    pageBuilder: (context, state) {
      return const NoTransitionPage(child: LikePostPage());
    },
  ),
];
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_list.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$postListHash() => r'26fa416a1015aa1faa4c8a95ba9ff8f9293ed9da';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$PostList
    extends BuildlessAutoDisposeAsyncNotifier<List<Post>> {
  late final String feedType;

  FutureOr<List<Post>> build(String feedType);
}

/// See also [PostList].
@ProviderFor(PostList)
const postListProvider = PostListFamily();

/// See also [PostList].
class PostListFamily extends Family<AsyncValue<List<Post>>> {
  /// See also [PostList].
  const PostListFamily();

  /// See also [PostList].
  PostListProvider call(String feedType) {
    return PostListProvider(feedType);
  }

  @override
  PostListProvider getProviderOverride(covariant PostListProvider provider) {
    return call(provider.feedType);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'postListProvider';
}

/// See also [PostList].
class PostListProvider
    extends AutoDisposeAsyncNotifierProviderImpl<PostList, List<Post>> {
  /// See also [PostList].
  PostListProvider(String feedType)
    : this._internal(
        () => PostList()..feedType = feedType,
        from: postListProvider,
        name: r'postListProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$postListHash,
        dependencies: PostListFamily._dependencies,
        allTransitiveDependencies: PostListFamily._allTransitiveDependencies,
        feedType: feedType,
      );

  PostListProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.feedType,
  }) : super.internal();

  final String feedType;

  @override
  FutureOr<List<Post>> runNotifierBuild(covariant PostList notifier) {
    return notifier.build(feedType);
  }

  @override
  Override overrideWith(PostList Function() create) {
    return ProviderOverride(
      origin: this,
      override: PostListProvider._internal(
        () => create()..feedType = feedType,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        feedType: feedType,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<PostList, List<Post>>
  createElement() {
    return _PostListProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PostListProvider && other.feedType == feedType;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, feedType.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin PostListRef on AutoDisposeAsyncNotifierProviderRef<List<Post>> {
  /// The parameter `feedType` of this provider.
  String get feedType;
}

class _PostListProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<PostList, List<Post>>
    with PostListRef {
  _PostListProviderElement(super.provider);

  @override
  String get feedType => (origin as PostListProvider).feedType;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

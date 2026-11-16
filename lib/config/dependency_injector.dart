import 'package:flutter/widgets.dart';

import '../repositories/post_repository.dart';
import '../repositories/post_repository_impl.dart';
import '../repositories/user_repository.dart';
import '../repositories/user_repository_impl.dart';
import '../services/api_service.dart';

/// Composition root: satu ApiService dipakai bersama oleh seluruh repository.
class DependencyInjector {
  DependencyInjector._();

  static ApiService? _apiService;
  static UserRepository? _userRepository;
  static PostRepository? _postRepository;

  static ApiService get apiService => _apiService ??= ApiService();
  static UserRepository get userRepository =>
      _userRepository ??= UserRepositoryImpl(apiService);
  static PostRepository get postRepository =>
      _postRepository ??= PostRepositoryImpl(apiService);

  static void initialize() {
    _apiService ??= ApiService();
    _userRepository ??= UserRepositoryImpl(_apiService!);
    _postRepository ??= PostRepositoryImpl(_apiService!);
  }

  static void dispose() {
    _apiService?.dispose();
    _apiService = null;
    _userRepository = null;
    _postRepository = null;
  }
}

/// Menyediakan dependency ke seluruh widget di bawahnya.
class DependencyScope extends InheritedWidget {
  const DependencyScope({super.key, required super.child});

  static DependencyScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<DependencyScope>();
    assert(scope != null, 'DependencyScope tidak ditemukan di widget tree');
    return scope!;
  }

  ApiService get apiService => DependencyInjector.apiService;
  UserRepository get userRepository => DependencyInjector.userRepository;
  PostRepository get postRepository => DependencyInjector.postRepository;

  @override
  bool updateShouldNotify(DependencyScope oldWidget) => false;
}

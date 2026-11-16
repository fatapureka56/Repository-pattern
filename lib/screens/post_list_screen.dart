import 'package:flutter/material.dart';
import '../config/dependency_injector.dart';
import '../models/post.dart';
import '../repositories/post_repository.dart';
import '../widgets/post_card.dart';

/// Halaman daftar post yang menggunakan PostRepository.
class PostListScreen extends StatefulWidget {
  const PostListScreen({super.key, this.repository});

  final PostRepository? repository;

  @override
  State<PostListScreen> createState() => _PostListScreenState();
}

class _PostListScreenState extends State<PostListScreen> {
  late final PostRepository _repository;
  bool _dependencyReady = false;
  List<Post> _posts = [];
  bool _loading = true;
  String? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_dependencyReady) {
      _repository = widget.repository ?? DependencyScope.of(context).postRepository;
      _dependencyReady = true;
      _loadPosts();
    }
  }

  Future<void> _loadPosts() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final result = await _repository.getPosts();
      if (!mounted) return;
      setState(() {
        _posts = result;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = 'Gagal memuat post. Periksa koneksi lalu coba lagi.';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Post Explorer', style: TextStyle(fontWeight: FontWeight.w800)),
          actions: [
            IconButton(onPressed: _loadPosts, icon: const Icon(Icons.refresh_rounded), tooltip: 'Muat ulang'),
          ],
        ),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : _error != null
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(_error!),
                        ElevatedButton(
                          onPressed: _loadPosts,
                          child: const Text('Coba Lagi'),
                        ),
                      ],
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: _loadPosts,
                    child: ListView.builder(
                      padding: const EdgeInsets.only(top: 4, bottom: 24),
                      itemCount: _posts.length + 1,
                      itemBuilder: (_, index) => index == 0
                          ? Padding(
                              padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
                              child: Container(
                                padding: const EdgeInsets.all(17),
                                decoration: BoxDecoration(color: const Color(0xFFEDEBFF), borderRadius: BorderRadius.circular(18)),
                                child: Row(children: [
                                  const Icon(Icons.auto_stories_rounded, color: Color(0xFF6558E8), size: 25),
                                  const SizedBox(width: 12),
                                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                    const Text('Jelajahi semua post', style: TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF39336F))),
                                    const SizedBox(height: 3),
                                    Text('${_posts.length} konten tersedia dari JSONPlaceholder', style: const TextStyle(fontSize: 11, color: Color(0xFF7771B0))),
                                  ])),
                                ]),
                              ),
                            )
                          : PostCard(post: _posts[index - 1]),
                    ),
                  ),
      );
}

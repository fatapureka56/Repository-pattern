import 'package:flutter/material.dart';
import '../models/post.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post});
  final Post post;

  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(19), border: Border.all(color: const Color(0xFFEDEEF5)), boxShadow: [BoxShadow(color: const Color(0xFF30305A).withOpacity(.035), blurRadius: 14, offset: const Offset(0, 5))]),
        child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: const Color(0xFFEDEBFF), borderRadius: BorderRadius.circular(9)), child: Text('POST #${post.id.toString().padLeft(2, '0')}', style: const TextStyle(color: Color(0xFF6558E8), fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: .6))), const Spacer(), const Icon(Icons.bookmark_border_rounded, color: Color(0xFF9A9BAE), size: 19)]),
          const SizedBox(height: 12),
          Text(post.title, style: const TextStyle(fontSize: 14, height: 1.35, fontWeight: FontWeight.w800, color: Color(0xFF292A45))),
          const SizedBox(height: 7),
          Text(post.body, maxLines: 3, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, height: 1.5, color: Color(0xFF85869A))),
          const SizedBox(height: 12),
          Row(children: [const Icon(Icons.person_outline_rounded, size: 15, color: Color(0xFF9293A8)), const SizedBox(width: 5), Text('User ${post.userId}', style: const TextStyle(fontSize: 10, color: Color(0xFF9293A8))), const Spacer(), const Text('Baca konten', style: TextStyle(fontSize: 10, color: Color(0xFF6558E8), fontWeight: FontWeight.w700))]),
        ])),
      );
}

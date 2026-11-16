import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'post_list_screen.dart';
import 'user_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.email = 'Mahasiswa'});
  final String email;

  @override
  Widget build(BuildContext context) {
    final name = email.contains('@') ? email.split('@').first : email;
    return Scaffold(
      appBar: AppBar(
        leading: Padding(padding: const EdgeInsets.all(9), child: Container(decoration: BoxDecoration(color: const Color(0xFFEAE7FF), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.shield_moon_rounded, color: Color(0xFF6558E8)))),
        title: const Text('SecureSpace', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: -.3)),
        actions: [IconButton(onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false), icon: const Icon(Icons.logout_rounded), tooltip: 'Keluar'), const SizedBox(width: 8)],
      ),
      body: ListView(padding: const EdgeInsets.fromLTRB(20, 12, 20, 32), children: [
        Text('DASHBOARD / OVERVIEW', style: TextStyle(fontSize: 10, letterSpacing: 1.6, fontWeight: FontWeight.w800, color: Colors.blueGrey.shade400)),
        const SizedBox(height: 10),
        Text('Halo, ${name.isEmpty ? 'Mahasiswa' : name} 👋', style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w800, color: Color(0xFF22233D), letterSpacing: -.7)),
        const SizedBox(height: 5),
        const Text('Siap melanjutkan eksplorasi aplikasi hari ini?', style: TextStyle(color: Color(0xFF85869A), fontSize: 13)),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF7669EE), Color(0xFF4D42B9)]), borderRadius: BorderRadius.circular(25), boxShadow: [BoxShadow(color: const Color(0xFF6558E8).withOpacity(.23), blurRadius: 22, offset: const Offset(0, 12))]),
          child: Stack(children: [
            Positioned(right: -12, top: -12, child: Icon(Icons.security_rounded, size: 125, color: Colors.white.withOpacity(.10))),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: Colors.white.withOpacity(.16), borderRadius: BorderRadius.circular(20)), child: const Text('PRAKTIKUM PEMROGRAMAN MOBILE', style: TextStyle(color: Colors.white, fontSize: 9, letterSpacing: 1.1, fontWeight: FontWeight.w800))),
              const SizedBox(height: 18),
              const Text('Build secure.\nThink smarter.', style: TextStyle(color: Colors.white, fontSize: 27, height: 1.13, fontWeight: FontWeight.w800, letterSpacing: -.5)),
              const SizedBox(height: 10),
              Text('Repository pattern • REST API • Input validation', style: TextStyle(color: Colors.white.withOpacity(.82), fontSize: 11)),
              const SizedBox(height: 20),
              Row(children: [const Icon(Icons.verified_user_rounded, color: Color(0xFFBFF4DD), size: 17), const SizedBox(width: 7), Text('Security learning workspace', style: TextStyle(color: Colors.white.withOpacity(.95), fontSize: 11, fontWeight: FontWeight.w600))]),
            ]),
          ]),
        ),
        const SizedBox(height: 24),
        const Text('Ringkasan fitur', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: Color(0xFF292A45))),
        const SizedBox(height: 13),
        Row(children: [
          Expanded(child: _metric('01', 'Repository', Icons.layers_rounded, const Color(0xFF6558E8))),
          const SizedBox(width: 12),
          Expanded(child: _metric('02', 'Validation', Icons.fact_check_rounded, const Color(0xFF16A58A))),
          const SizedBox(width: 12),
          Expanded(child: _metric('03', 'Logging', Icons.receipt_long_rounded, const Color(0xFFEF9B48))),
        ]),
        const SizedBox(height: 25),
        const Text('Jelajahi data', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: Color(0xFF292A45))),
        const SizedBox(height: 5),
        const Text('Pilih modul untuk melihat data dari JSONPlaceholder.', style: TextStyle(color: Color(0xFF85869A), fontSize: 12)),
        const SizedBox(height: 14),
        _featureCard(context, icon: Icons.article_rounded, title: 'Post Explorer', subtitle: 'Jelajahi artikel dan konten REST API', tag: '100 POSTS', color: const Color(0xFF6558E8), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PostListScreen()))),
        const SizedBox(height: 12),
        _featureCard(context, icon: Icons.groups_rounded, title: 'User Directory', subtitle: 'Lihat profil dan informasi pengguna', tag: '10 USERS', color: const Color(0xFF159D87), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const UserListScreen()))),
        const SizedBox(height: 20),
        Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: const Color(0xFFEDEBFF), borderRadius: BorderRadius.circular(17)), child: const Row(children: [Icon(Icons.lightbulb_outline_rounded, color: Color(0xFF6558E8)), SizedBox(width: 11), Expanded(child: Text('Tips: tarik layar ke bawah pada daftar untuk memuat ulang data terbaru.', style: TextStyle(fontSize: 11, height: 1.45, color: Color(0xFF5D58A0))))])),
      ]),
    );
  }

  Widget _metric(String number, String label, IconData icon, Color color) => Container(padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFEDEEF5))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(icon, color: color, size: 20), const SizedBox(height: 12), Text(number, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: Color(0xFF292A45))), Text(label, style: const TextStyle(fontSize: 10, color: Color(0xFF85869A), fontWeight: FontWeight.w600))]));

  Widget _featureCard(BuildContext context, {required IconData icon, required String title, required String subtitle, required String tag, required Color color, required VoidCallback onTap}) => Material(color: Colors.white, borderRadius: BorderRadius.circular(20), child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(20), child: Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFEDEEF5))), child: Row(children: [Container(width: 49, height: 49, decoration: BoxDecoration(color: color.withOpacity(.10), borderRadius: BorderRadius.circular(15)), child: Icon(icon, color: color, size: 25)), const SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF292A45))), const SizedBox(height: 4), Text(subtitle, style: const TextStyle(fontSize: 11, color: Color(0xFF85869A)))])), Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text(tag, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: .6, color: color)), const SizedBox(height: 8), Icon(Icons.arrow_forward_rounded, color: color, size: 19)])]))));
}

import 'package:flutter/material.dart';
import '../utils/validators.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hidePassword = true;
  bool _remember = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => HomeScreen(email: _email.text.trim())),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Stack(children: [
          Positioned(top: -100, right: -80, child: _orb(260, const Color(0xFFDED9FF))),
          Positioned(bottom: -100, left: -90, child: _orb(250, const Color(0xFFD9F1FF))),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(
                      height: 62, width: 62,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFF8174F5), Color(0xFF5144C8)]),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: const Color(0xFF6558E8).withOpacity(.28), blurRadius: 22, offset: const Offset(0, 10))],
                      ),
                      child: const Icon(Icons.shield_moon_rounded, color: Colors.white, size: 32),
                    ),
                    const SizedBox(height: 34),
                    const Text('Selamat datang\nkembali!', style: TextStyle(fontSize: 34, height: 1.12, fontWeight: FontWeight.w800, letterSpacing: -.8, color: Color(0xFF20213A))),
                    const SizedBox(height: 12),
                    const Text('Masuk untuk melanjutkan ke ruang kerja\nRPL & Keamanan Kode.', style: TextStyle(fontSize: 15, height: 1.5, color: Color(0xFF777991))),
                    const SizedBox(height: 32),
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28), border: Border.all(color: const Color(0xFFEDEEF5)), boxShadow: [BoxShadow(color: const Color(0xFF30305A).withOpacity(.06), blurRadius: 30, offset: const Offset(0, 14))]),
                      child: Form(key: _formKey, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        const Text('Login akun', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: Color(0xFF272842))),
                        const SizedBox(height: 22),
                        _fieldLabel('EMAIL'),
                        TextFormField(
                          controller: _email, keyboardType: TextInputType.emailAddress,
                          decoration: _decoration('nama@email.com', Icons.mail_outline_rounded),
                          validator: Validators.validateEmail,
                        ),
                        const SizedBox(height: 18),
                        _fieldLabel('PASSWORD'),
                        TextFormField(
                          controller: _password, obscureText: _hidePassword,
                          decoration: _decoration('Masukkan password', Icons.lock_outline_rounded).copyWith(
                            suffixIcon: IconButton(icon: Icon(_hidePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined), onPressed: () => setState(() => _hidePassword = !_hidePassword)),
                          ),
                          validator: Validators.validatePassword,
                        ),
                        const SizedBox(height: 7),
                        const Text('Min. 8 karakter • huruf kapital • angka • simbol', style: TextStyle(fontSize: 10, color: Color(0xFF9293A8))),
                        const SizedBox(height: 12),
                        Row(children: [
                          SizedBox(height: 24, width: 24, child: Checkbox(value: _remember, onChanged: (v) => setState(() => _remember = v ?? false), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)), activeColor: const Color(0xFF6558E8))),
                          const SizedBox(width: 8), const Text('Ingat saya', style: TextStyle(color: Color(0xFF777991), fontSize: 13)),
                          const Spacer(), const Text('Akses demo', style: TextStyle(color: Color(0xFF6558E8), fontWeight: FontWeight.w700, fontSize: 13)),
                        ]),
                        const SizedBox(height: 24),
                        SizedBox(width: double.infinity, height: 54, child: ElevatedButton(
                          onPressed: _login,
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6558E8), foregroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                          child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('Masuk ke dashboard', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)), SizedBox(width: 10), Icon(Icons.arrow_forward_rounded, size: 19)]),
                        )),
                      ])),
                    ),
                    const SizedBox(height: 22),
                    const Center(child: Text('SECURESPACE  •  RPL & CODE SECURITY', style: TextStyle(fontSize: 10, letterSpacing: 1.5, color: Color(0xFF9A9BAE), fontWeight: FontWeight.w700))),
                  ]),
                ),
              ),
            ),
          ),
        ]),
      );

  Widget _orb(double size, Color color) => Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, color: color.withOpacity(.55)));
  Widget _fieldLabel(String text) => Padding(padding: const EdgeInsets.only(bottom: 9), child: Text(text, style: const TextStyle(fontSize: 10, letterSpacing: 1.2, color: Color(0xFF777991), fontWeight: FontWeight.w800)));
  InputDecoration _decoration(String hint, IconData icon) => InputDecoration(
    hintText: hint, prefixIcon: Icon(icon, size: 20, color: const Color(0xFF9293A8)), filled: true, fillColor: const Color(0xFFF7F7FB),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFEDEEF5))),
    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFF8174F5), width: 1.5)),
  );
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../core/theme/app_colors.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _namaCtrl  = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _hpCtrl    = TextEditingController();
  final _passCtrl  = TextEditingController();
  final _konfCtrl  = TextEditingController();

  bool _obscurePass = true;
  bool _termsAgreed = false;
  bool _googleLoad  = false;

  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
  );

  @override
  void dispose() {
    _namaCtrl.dispose(); _emailCtrl.dispose(); _hpCtrl.dispose();
    _passCtrl.dispose(); _konfCtrl.dispose();
    super.dispose();
  }

  // ── Google Sign-In ─────────────────────────────────────────────────────────
  Future<void> _registerWithGoogle() async {
    setState(() => _googleLoad = true);
    try {
      await _googleSignIn.signOut(); // supaya selalu muncul picker
      final account = await _googleSignIn.signIn();
      if (!mounted) return;
      if (account == null) return; // user cancel

      _showGoogleConfirmDialog(
        name:  account.displayName ?? 'Pengguna Google',
        email: account.email,
        photo: account.photoUrl,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: const Text('Gagal masuk dengan Google. Coba lagi.'),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(16),
      ));
    } finally {
      if (mounted) setState(() => _googleLoad = false);
    }
  }

  // ── Dialog konfirmasi akun Google ──────────────────────────────────────────
  void _showGoogleConfirmDialog({
    required String name,
    required String email,
    String? photo,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon sukses
              Container(
                width: 56, height: 56,
                decoration: const BoxDecoration(
                    color: Color(0xFFDCFCE7), shape: BoxShape.circle),
                child: const Icon(Icons.check_circle_rounded,
                    color: Color(0xFF16A34A), size: 32),
              ),
              const SizedBox(height: 14),

              const Text('Gunakan akun ini?',
                  style: TextStyle(
                      fontSize: 17, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              const Text('Akun Google berikut akan digunakan untuk mendaftar.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
              const SizedBox(height: 16),

              // Info akun
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: AppColors.outlineVariant.withOpacity(0.5))),
                child: Row(children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: AppColors.primaryFixed,
                    backgroundImage:
                    photo != null ? NetworkImage(photo) : null,
                    child: photo == null
                        ? Text(name.isNotEmpty ? name[0].toUpperCase() : 'G',
                        style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold, fontSize: 18))
                        : null,
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 2),
                      Text(email,
                          style: const TextStyle(
                              fontSize: 12, color: AppColors.onSurfaceVariant),
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  )),
                ]),
              ),
              const SizedBox(height: 20),

              // Tombol
              Row(children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      _registerWithGoogle(); // pilih akun lain
                    },
                    style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.outlineVariant),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(vertical: 11)),
                    child: const Text('Akun Lain',
                        style: TextStyle(color: AppColors.onSurfaceVariant)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 2,
                  child: FilledButton(
                    onPressed: () {
                      Navigator.pop(context);
                      context.go('/dashboard');
                    },
                    style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(vertical: 11)),
                    child: const Text('Ya, Lanjutkan',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ]),
            ],
          ),
        ),
      ),
    );
  }

  // ── Build ──────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface.withOpacity(0.8),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => context.go('/login'),
        ),
        title: const Text('POLISI PENGADUAN',
            style: TextStyle(
                color: AppColors.primary, fontWeight: FontWeight.w800)),
        actions: const [
          Padding(
              padding: EdgeInsets.only(right: 16),
              child: Icon(Icons.shield, color: AppColors.primary)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [

          // ── Hero ──────────────────────────────────────────────────────────
          Column(children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: AppColors.primaryFixed,
                  borderRadius: BorderRadius.circular(16)),
              child: const Icon(Icons.person_add,
                  size: 48, color: AppColors.primary),
            ),
            const SizedBox(height: 12),
            Text('Buat Akun Baru',
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text('Bergabunglah untuk melaporkan kejadian dengan aman.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: AppColors.onSurfaceVariant)),
          ]),
          const SizedBox(height: 24),

          // ── Form ──────────────────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.outlineVariant),
              boxShadow: [BoxShadow(
                  color: Colors.black.withOpacity(0.03), blurRadius: 6)],
            ),
            child: Column(children: [
              _buildField('Nama Lengkap', Icons.person_outline, _namaCtrl),
              const SizedBox(height: 16),
              _buildField('Email', Icons.mail_outline, _emailCtrl,
                  type: TextInputType.emailAddress),
              const SizedBox(height: 16),
              _buildField('Nomor HP', Icons.call_outlined, _hpCtrl,
                  type: TextInputType.phone),
              const SizedBox(height: 16),
              _buildField('Password', Icons.lock_outline, _passCtrl,
                  obscure: _obscurePass,
                  trailing: IconButton(
                    icon: Icon(
                        _obscurePass ? Icons.visibility : Icons.visibility_off,
                        color: AppColors.onSurfaceVariant),
                    onPressed: () =>
                        setState(() => _obscurePass = !_obscurePass),
                  )),
              const SizedBox(height: 16),
              _buildField('Konfirmasi Password',
                  Icons.lock_reset_outlined, _konfCtrl, obscure: true),
              const SizedBox(height: 16),

              // Terms
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Checkbox(
                    value: _termsAgreed,
                    onChanged: (v) =>
                        setState(() => _termsAgreed = v ?? false),
                    activeColor: AppColors.primary),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: RichText(
                      text: const TextSpan(
                        style: TextStyle(
                            fontSize: 12,
                            color: AppColors.onSurfaceVariant),
                        children: [
                          TextSpan(text: 'Saya setuju dengan '),
                          TextSpan(text: 'Syarat & Ketentuan',
                              style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold)),
                          TextSpan(text: ' serta '),
                          TextSpan(text: 'Kebijakan Privasi',
                              style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold)),
                          TextSpan(text: ' layanan pelaporan ini.'),
                        ],
                      ),
                    ),
                  ),
                ),
              ]),
              const SizedBox(height: 20),

              // Tombol Daftar
              SizedBox(
                width: double.infinity, height: 52,
                child: FilledButton.icon(
                  onPressed: _termsAgreed
                      ? () => context.go('/dashboard')
                      : null,
                  style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: const StadiumBorder()),
                  icon: const Icon(Icons.how_to_reg),
                  label: const Text('Daftar',
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ]),
          ),
          const SizedBox(height: 16),

          // ── Divider atau ──────────────────────────────────────────────────
          Row(children: [
            const Expanded(child: Divider(color: AppColors.outlineVariant)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text('atau',
                  style: Theme.of(context).textTheme.labelMedium
                      ?.copyWith(color: AppColors.onSurfaceVariant)),
            ),
            const Expanded(child: Divider(color: AppColors.outlineVariant)),
          ]),
          const SizedBox(height: 16),

          // ── Tombol Google ─────────────────────────────────────────────────
          SizedBox(
            width: double.infinity, height: 52,
            child: OutlinedButton(
              onPressed: _googleLoad ? null : _registerWithGoogle,
              style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.onSurface,
                  side: BorderSide(
                      color: AppColors.outlineVariant.withOpacity(0.8)),
                  shape: const StadiumBorder(),
                  backgroundColor: AppColors.surfaceContainerLowest),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: _googleLoad
                    ? const SizedBox(
                    key: ValueKey('ld'),
                    width: 22, height: 22,
                    child: CircularProgressIndicator(
                        color: AppColors.primary, strokeWidth: 2.5))
                    : Row(
                  key: const ValueKey('tx'),
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _GoogleLogo(),
                    const SizedBox(width: 10),
                    const Text('Daftar dengan Google',
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.onSurface)),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // ── Link login ────────────────────────────────────────────────────
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text('Sudah punya akun? ',
                style: TextStyle(color: AppColors.onSurfaceVariant)),
            GestureDetector(
              onTap: () => context.go('/login'),
              child: const Text('Masuk di sini',
                  style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold)),
            ),
          ]),
          const SizedBox(height: 16),
        ]),
      ),
    );
  }

  // ── Field builder (sama seperti semula) ───────────────────────────────────
  Widget _buildField(
      String label, IconData icon, TextEditingController ctrl, {
        bool obscure = false,
        TextInputType? type,
        Widget? trailing,
      }) {
    return Container(
      decoration: BoxDecoration(
          color: AppColors.secondaryContainer.withOpacity(0.3),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
          border: const Border(
              bottom: BorderSide(color: AppColors.outline, width: 2))),
      child: TextField(
        controller: ctrl,
        obscureText: obscure,
        keyboardType: type,
        decoration: InputDecoration(
            labelText: label,
            prefixIcon: Icon(icon, color: AppColors.onSurfaceVariant),
            suffixIcon: trailing,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 14)),
      ),
    );
  }
}

// ── Google Logo ────────────────────────────────────────────────────────────────
class _GoogleLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) => SizedBox(
      width: 22, height: 22,
      child: CustomPaint(painter: _GoogleLogoPainter()));
}

class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r  = size.width / 2;
    final sw = size.width * 0.18;

    for (final a in <List<dynamic>>[
      [const Color(0xFF4285F4), -1.4,  1.9],
      [const Color(0xFFEA4335), -2.8,  1.0],
      [const Color(0xFFFBBC05),  2.4,  1.1],
      [const Color(0xFF34A853),  0.4,  1.0],
    ]) {
      canvas.drawArc(
        Rect.fromCircle(center: Offset(cx, cy), radius: r),
        a[1] as double, a[2] as double, false,
        Paint()
          ..color = a[0] as Color
          ..style = PaintingStyle.stroke
          ..strokeWidth = sw,
      );
    }
    canvas.drawRect(
      Rect.fromLTWH(cx, cy - size.height * 0.09, r + 1, size.height * 0.18),
      Paint()..color = const Color(0xFF4285F4),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}
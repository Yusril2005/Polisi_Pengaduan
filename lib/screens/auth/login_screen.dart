import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _formKey         = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passController  = TextEditingController();

  bool _obscure       = true;
  bool _loading       = false;
  bool _googleLoading = false;
  bool _rememberMe    = false;

  late AnimationController _animController;
  late Animation<double>   _fadeAnim;
  late Animation<Offset>   _slideAnim;

  static const _demoEmail  = 'user@polri.go.id';
  static const _demoPass   = 'password123';
  static const _adminEmail = 'admin@polri.go.id';
  static const _adminPass  = 'admin123';

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));
    _fadeAnim  = CurvedAnimation(
        parent: _animController, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.1), end: Offset.zero,
    ).animate(CurvedAnimation(
        parent: _animController, curve: Curves.easeOutCubic));
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    _emailController.dispose();
    _passController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _loading = false);

    final email = _emailController.text.trim();
    final pass  = _passController.text.trim();

    if (email == _adminEmail && pass == _adminPass) {
      context.go('/admin');
    } else if (email == _demoEmail && pass == _demoPass) {
      context.go('/dashboard');
    } else {
      _showError('Email atau password salah.\n'
          'Demo: user@polri.go.id / password123');
    }
  }

  Future<void> _loginWithGoogle() async {
    setState(() => _googleLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _googleLoading = false);
    // TODO: implementasi Google Sign-In sesungguhnya
    context.go('/dashboard');
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(children: [
          const Icon(Icons.error_outline, color: Colors.white, size: 18),
          const SizedBox(width: 8),
          Expanded(child: Text(msg)),
        ]),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  void _fillDemo()  {
    _emailController.text = _demoEmail;
    _passController.text  = _demoPass;
  }

  void _fillAdmin() {
    _emailController.text = _adminEmail;
    _passController.text  = _adminPass;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnim,
          child: SlideTransition(
            position: _slideAnim,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  const SizedBox(height: 24),
                  _buildHeader(),
                  const SizedBox(height: 24),
                  _buildHeroImage(),
                  const SizedBox(height: 24),
                  _buildFormCard(),
                  const SizedBox(height: 16),
                  _buildDemoButtons(),
                  const SizedBox(height: 20),
                  _buildSecurityBadge(),
                  const SizedBox(height: 16),
                  _buildFooter(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 44, height: 44,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [BoxShadow(
                color: AppColors.primary.withOpacity(0.3),
                blurRadius: 12, offset: const Offset(0, 4))],
          ),
          child: const Icon(Icons.policy, color: Colors.white, size: 24),
        ),
        const SizedBox(width: 10),
        const Text('POLISI PENGADUAN',
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w800,
              fontSize: 22,
              letterSpacing: 0.5,
            )),
      ],
    );
  }

  Widget _buildHeroImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 190,
        width: double.infinity,
        color: AppColors.surfaceContainerHigh,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const Opacity(
              opacity: 0.15,
              child: Icon(Icons.account_balance,
                  size: 120, color: AppColors.primary),
            ),
            Positioned(top: -20, right: -20,
              child: Container(width: 100, height: 100,
                decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    shape: BoxShape.circle),
              ),
            ),
            Positioned(bottom: -30, left: -10,
              child: Container(width: 120, height: 120,
                decoration: BoxDecoration(
                    color: AppColors.primaryContainer.withOpacity(0.2),
                    shape: BoxShape.circle),
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.primary.withOpacity(0.05),
                      AppColors.primary.withOpacity(0.65),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 16, left: 16, right: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text('PELAYANAN PUBLIK',
                        style: TextStyle(
                          color: Colors.white, fontSize: 10,
                          letterSpacing: 3, fontWeight: FontWeight.w600,
                        )),
                  ),
                  const SizedBox(height: 4),
                  const Text('Respon Cepat & Terpadu',
                      style: TextStyle(
                        color: Colors.white, fontSize: 20,
                        fontWeight: FontWeight.bold,
                      )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.5)),
        boxShadow: [BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 16, offset: const Offset(0, 4))],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Masuk ke Akun Anda',
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold,
                    color: AppColors.onSurface)),
            const SizedBox(height: 4),
            Text('Akses layanan pengaduan terintegrasi POLRI.',
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: AppColors.onSurfaceVariant)),
            const SizedBox(height: 24),

            _buildLabel('Email'),
            const SizedBox(height: 6),
            _buildEmailField(),
            const SizedBox(height: 18),

            _buildLabel('Password'),
            const SizedBox(height: 6),
            _buildPasswordField(),
            const SizedBox(height: 4),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(children: [
                  SizedBox(width: 24, height: 24,
                    child: Checkbox(
                      value: _rememberMe,
                      onChanged: (v) =>
                          setState(() => _rememberMe = v ?? false),
                      activeColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text('Ingat saya',
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: AppColors.onSurfaceVariant)),
                ]),
                TextButton(
                  onPressed: _showForgotDialog,
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text('Lupa Password?',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      )),
                ),
              ],
            ),
            const SizedBox(height: 20),

            _buildLoginButton(),
            const SizedBox(height: 16),

            // Divider atau
            _buildDivider(),
            const SizedBox(height: 16),

            // Tombol Google
            _buildGoogleButton(),
            const SizedBox(height: 20),

            // Divider atau
            _buildDivider(),
            const SizedBox(height: 16),

            // Register link
            Center(
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(
                      color: AppColors.onSurfaceVariant, fontSize: 14),
                  children: [
                    const TextSpan(text: 'Belum punya akun? '),
                    WidgetSpan(
                      child: GestureDetector(
                        onTap: () => context.go('/register'),
                        child: const Text('Daftar Akun',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            )),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Row(children: [
      const Expanded(child: Divider(color: AppColors.outlineVariant)),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Text('atau',
            style: Theme.of(context).textTheme.labelMedium
                ?.copyWith(color: AppColors.onSurfaceVariant)),
      ),
      const Expanded(child: Divider(color: AppColors.outlineVariant)),
    ]);
  }

  Widget _buildGoogleButton() {
    return SizedBox(
      width: double.infinity, height: 52,
      child: OutlinedButton(
        onPressed: _googleLoading ? null : _loginWithGoogle,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(
              color: AppColors.outlineVariant, width: 1.5),
          shape: const StadiumBorder(),
          backgroundColor: AppColors.surfaceContainerLowest,
        ),
        child: _googleLoading
            ? const SizedBox(width: 22, height: 22,
            child: CircularProgressIndicator(strokeWidth: 2.5))
            : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 24, height: 24,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
                boxShadow: [BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 2)],
              ),
              child: const Center(
                child: Text('G',
                    style: TextStyle(
                      color: Color(0xFF4285F4),
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    )),
              ),
            ),
            const SizedBox(width: 12),
            const Text('Lanjutkan dengan Google',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.onSurface,
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(text,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: AppColors.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        ));
  }

  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      style: const TextStyle(fontSize: 15),
      validator: (v) {
        if (v == null || v.trim().isEmpty) return 'Email tidak boleh kosong';
        final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
        if (!emailRegex.hasMatch(v.trim())) return 'Format email tidak valid';
        return null;
      },
      decoration: _inputDecoration(
        hint: 'nama@email.com',
        icon: Icons.mail_outline_rounded,
      ),
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passController,
      obscureText: _obscure,
      textInputAction: TextInputAction.done,
      onFieldSubmitted: (_) => _login(),
      style: const TextStyle(fontSize: 15),
      validator: (v) {
        if (v == null || v.isEmpty) return 'Password tidak boleh kosong';
        if (v.length < 6) return 'Password minimal 6 karakter';
        return null;
      },
      decoration: _inputDecoration(
        hint: 'Masukkan password',
        icon: Icons.lock_outline_rounded,
        suffix: IconButton(
          icon: Icon(
            _obscure
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            color: AppColors.outline, size: 20,
          ),
          onPressed: () => setState(() => _obscure = !_obscure),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
    Widget? suffix,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AppColors.outline, fontSize: 14),
      prefixIcon: Icon(icon, color: AppColors.outline, size: 20),
      suffixIcon: suffix,
      filled: true,
      fillColor: AppColors.surfaceContainerLow,
      contentPadding: const EdgeInsets.symmetric(
          horizontal: 16, vertical: 14),
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
        borderSide: BorderSide(
            color: AppColors.outlineVariant.withOpacity(0.6), width: 0),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        borderSide: BorderSide(color: AppColors.primary, width: 2),
      ),
      errorBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        borderSide: BorderSide(color: AppColors.error, width: 1.5),
      ),
      focusedErrorBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        borderSide: BorderSide(color: AppColors.error, width: 2),
      ),
      errorStyle: const TextStyle(color: AppColors.error, fontSize: 11),
    );
  }

  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity, height: 52,
      child: FilledButton(
        onPressed: _loading ? null : _login,
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          disabledBackgroundColor: AppColors.primary.withOpacity(0.6),
          shape: const StadiumBorder(),
          elevation: 2,
          shadowColor: AppColors.primary.withOpacity(0.4),
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: _loading
              ? const SizedBox(key: ValueKey('loading'),
              width: 22, height: 22,
              child: CircularProgressIndicator(
                  color: Colors.white, strokeWidth: 2.5))
              : const Row(key: ValueKey('login'),
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Login',
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold,
                        letterSpacing: 0.5)),
                SizedBox(width: 8),
                Icon(Icons.login_rounded, size: 20),
              ]),
        ),
      ),
    );
  }

  Widget _buildDemoButtons() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
            color: AppColors.outlineVariant.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Icon(Icons.info_outline,
                size: 14, color: AppColors.onSurfaceVariant),
            const SizedBox(width: 4),
            Text('Akun Demo',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                )),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: _DemoButton(
              label: 'Masuk sebagai\nMasyarakat',
              icon: Icons.person_outline,
              color: AppColors.primary,
              onTap: () { _fillDemo(); _login(); },
            )),
            const SizedBox(width: 10),
            Expanded(child: _DemoButton(
              label: 'Masuk sebagai\nAdmin',
              icon: Icons.admin_panel_settings_outlined,
              color: AppColors.secondary,
              onTap: () { _fillAdmin(); _login(); },
            )),
          ]),
        ],
      ),
    );
  }

  Widget _buildSecurityBadge() {
    return Opacity(
      opacity: 0.5,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.outlineVariant),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.verified_user,
                size: 14, color: AppColors.onSurface),
            const SizedBox(width: 5),
            Text('SECURE END-TO-END ENCRYPTION',
                style: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(letterSpacing: 1)),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Text(
      '© 2024 Kepolisian Republik Indonesia. Seluruh hak cipta dilindungi.',
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.labelSmall
          ?.copyWith(color: AppColors.outline),
    );
  }

  void _showForgotDialog() {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20)),
        title: const Row(children: [
          Icon(Icons.lock_reset, color: AppColors.primary),
          SizedBox(width: 8),
          Text('Reset Password'),
        ]),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Masukkan email Anda. Kami akan mengirimkan link reset password.',
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: ctrl,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: 'Email',
                prefixIcon: const Icon(Icons.mail_outline, size: 18),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)),
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 12),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal',
                style: TextStyle(color: AppColors.onSurfaceVariant)),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text(
                      'Link reset telah dikirim ke email Anda.'),
                  backgroundColor: AppColors.primaryContainer,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  margin: const EdgeInsets.all(16),
                ),
              );
            },
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Kirim'),
          ),
        ],
      ),
    );
  }
}

// ─── Demo Button Widget ───────────────────────────────────────────────────────
class _DemoButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _DemoButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,x
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color.withOpacity(0.08),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 22),
              const SizedBox(height: 4),
              Text(label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    color: color,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/bottom_nav_bar.dart';

class ProfilScreen extends StatefulWidget {
  const ProfilScreen({super.key});
  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  File? _profileImage;
  final ImagePicker _picker = ImagePicker();

  String _nama   = 'Budi Santoso';
  String _nik    = '3275000000000001';
  String _email  = 'budi.santoso@email.com';
  String _noTelp = '+62 812-3456-7890';

  // ── Warna dark helpers ─────────────────────────────────────────────────────
  static const _bg         = AppColors.background;          // 0xFF131318
  static const _card       = AppColors.surfaceContainer;    // 0xFF1E1E24
  static const _cardLow    = AppColors.surfaceContainerLow; // 0xFF1A1A20
  static const _border     = AppColors.outlineVariant;      // 0xFF46464F
  static const _textPri    = AppColors.onSurface;           // 0xFFE5E1E9
  static const _textSec    = AppColors.onSurfaceVariant;    // 0xFFC6C5D4
  static const _iconBg     = AppColors.primaryContainer;    // 0xFF343D96
  static const _accent     = AppColors.primary;             // 0xFFBDC2FF

  // ── Snackbar ───────────────────────────────────────────────────────────────
  void _snack(String msg, {Color color = const Color(0xFF16A34A)}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.all(16),
    ));
  }

  // ── Pick Image ─────────────────────────────────────────────────────────────
  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? picked = await _picker.pickImage(
          source: source, imageQuality: 80, maxWidth: 512, maxHeight: 512);
      if (picked != null) {
        setState(() => _profileImage = File(picked.path));
        if (mounted) _snack('Foto profil berhasil diperbarui');
      }
    } catch (e) {
      if (mounted) _snack('Gagal memilih foto: $e', color: Colors.red);
    }
  }

  // ── Photo Options Sheet ────────────────────────────────────────────────────
  void _showPhotoOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: _card,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _handle(),
              const SizedBox(height: 12),
              Text('Ganti Foto Profil',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w700,
                      color: _textPri)),
              const SizedBox(height: 16),
              _sheetTile(ctx, Icons.camera_alt_outlined,
                  'Ambil Foto', 'Gunakan kamera perangkat',
                      () => _pickImage(ImageSource.camera)),
              _sheetTile(ctx, Icons.photo_library_outlined,
                  'Pilih dari Galeri', 'Pilih foto dari penyimpanan',
                      () => _pickImage(ImageSource.gallery)),
              if (_profileImage != null)
                ListTile(
                  leading: _iconBox(Icons.delete_outline,
                      bg: const Color(0xFF3B1010),
                      color: const Color(0xFFFF6B6B)),
                  title: const Text('Hapus Foto',
                      style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFFF6B6B))),
                  onTap: () {
                    Navigator.pop(ctx);
                    setState(() => _profileImage = null);
                    _snack('Foto profil dihapus',
                        color: AppColors.surfaceContainerHigh);
                  },
                ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sheetTile(BuildContext ctx, IconData icon,
      String title, String sub, VoidCallback onTap) {
    return ListTile(
      leading: _iconBox(icon),
      title: Text(title,
          style: const TextStyle(
              fontWeight: FontWeight.w600, color: _textPri)),
      subtitle: Text(sub,
          style: const TextStyle(color: _textSec, fontSize: 12)),
      onTap: () { Navigator.pop(ctx); onTap(); },
    );
  }

  // ── Edit Profil Sheet ──────────────────────────────────────────────────────
  void _showEditProfil() {
    final namaCtrl  = TextEditingController(text: _nama);
    final nikCtrl   = TextEditingController(text: _nik);
    final emailCtrl = TextEditingController(text: _email);
    final telCtrl   = TextEditingController(text: _noTelp);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: _card,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
            left: 20, right: 20, top: 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: _handle()),
              const SizedBox(height: 16),
              const Text('Edit Profil',
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w800,
                      color: _textPri)),
              const SizedBox(height: 20),
              _field('Nama Lengkap', namaCtrl),
              const SizedBox(height: 14),
              _field('NIK', nikCtrl, type: TextInputType.number),
              const SizedBox(height: 14),
              _field('Email', emailCtrl, type: TextInputType.emailAddress),
              const SizedBox(height: 14),
              _field('Nomor Telepon', telCtrl, type: TextInputType.phone),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (namaCtrl.text.trim().isNotEmpty)
                        _nama = namaCtrl.text.trim();
                      if (nikCtrl.text.trim().isNotEmpty)
                        _nik = nikCtrl.text.trim();
                      if (emailCtrl.text.trim().isNotEmpty)
                        _email = emailCtrl.text.trim();
                      if (telCtrl.text.trim().isNotEmpty)
                        _noTelp = telCtrl.text.trim();
                    });
                    Navigator.pop(ctx);
                    _snack('Profil berhasil diperbarui');
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: _accent,
                      foregroundColor: AppColors.onPrimary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  child: const Text('Simpan Perubahan',
                      style: TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w700)),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  // ── Pengaturan Akun Sheet ──────────────────────────────────────────────────
  void _showPengaturanAkun() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: _card,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.55, maxChildSize: 0.85,
        minChildSize: 0.4, expand: false,
        builder: (_, sc) => Column(children: [
          Padding(
            padding: const EdgeInsets.symmetric(
                vertical: 16, horizontal: 20),
            child: Column(children: [
              _handle(),
              const SizedBox(height: 16),
              const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Pengaturan Akun',
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w800,
                          color: _textPri))),
            ]),
          ),
          Divider(height: 1, color: _border),
          Expanded(
            child: ListView(
              controller: sc,
              padding: const EdgeInsets.symmetric(
                  horizontal: 20, vertical: 12),
              children: [
                _SettingItem(
                    icon: Icons.lock_outline,
                    label: 'Ubah Kata Sandi',
                    onTap: () {
                      Navigator.pop(ctx);
                      _showUbahPassword();
                    }),
                const SizedBox(height: 10),
                _SettingItem(
                    icon: Icons.notifications_outlined,
                    label: 'Notifikasi',
                    onTap: () {
                      Navigator.pop(ctx);
                      _snack('Pengaturan notifikasi dibuka',
                          color: AppColors.surfaceContainerHigh);
                    }),
                const SizedBox(height: 10),
                _SettingItem(
                    icon: Icons.privacy_tip_outlined,
                    label: 'Privasi & Keamanan',
                    onTap: () {
                      Navigator.pop(ctx);
                      _snack('Pengaturan privasi dibuka',
                          color: AppColors.surfaceContainerHigh);
                    }),
                const SizedBox(height: 10),
                _SettingItem(
                    icon: Icons.language_outlined,
                    label: 'Bahasa',
                    trailing: 'Indonesia',
                    onTap: () {}),
              ],
            ),
          ),
        ]),
      ),
    );
  }

  // ── Ubah Password Sheet ────────────────────────────────────────────────────
  void _showUbahPassword() {
    final lamaCtrl = TextEditingController();
    final baruCtrl = TextEditingController();
    final konfCtrl = TextEditingController();
    bool showLama = false, showBaru = false, showKonf = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: _card,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx2, setInner) => Padding(
          padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx2).viewInsets.bottom,
              left: 20, right: 20, top: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: _handle()),
                const SizedBox(height: 16),
                const Text('Ubah Kata Sandi',
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w800,
                        color: _textPri)),
                const SizedBox(height: 20),
                _field('Kata Sandi Lama', lamaCtrl,
                    obscure: !showLama,
                    suffix: IconButton(
                        icon: Icon(showLama
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                            color: _textSec),
                        onPressed: () =>
                            setInner(() => showLama = !showLama))),
                const SizedBox(height: 14),
                _field('Kata Sandi Baru', baruCtrl,
                    obscure: !showBaru,
                    suffix: IconButton(
                        icon: Icon(showBaru
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                            color: _textSec),
                        onPressed: () =>
                            setInner(() => showBaru = !showBaru))),
                const SizedBox(height: 14),
                _field('Konfirmasi Kata Sandi', konfCtrl,
                    obscure: !showKonf,
                    suffix: IconButton(
                        icon: Icon(showKonf
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                            color: _textSec),
                        onPressed: () =>
                            setInner(() => showKonf = !showKonf))),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (baruCtrl.text != konfCtrl.text) {
                        _snack('Kata sandi baru tidak cocok',
                            color: AppColors.error);
                        return;
                      }
                      Navigator.pop(ctx2);
                      _snack('Kata sandi berhasil diubah');
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: _accent,
                        foregroundColor: AppColors.onPrimary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12))),
                    child: const Text('Simpan Kata Sandi',
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Bantuan Sheet ──────────────────────────────────────────────────────────
  void _showBantuan() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: _card,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.6, maxChildSize: 0.9,
        minChildSize: 0.4, expand: false,
        builder: (_, sc) => Column(children: [
          Padding(
            padding: const EdgeInsets.symmetric(
                vertical: 16, horizontal: 20),
            child: Column(children: [
              _handle(),
              const SizedBox(height: 16),
              const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Bantuan',
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w800,
                          color: _textPri))),
            ]),
          ),
          Divider(height: 1, color: _border),
          Expanded(
            child: ListView(
              controller: sc,
              padding: const EdgeInsets.all(20),
              children: [
                _FaqItem(
                    pertanyaan: 'Bagaimana cara membuat laporan?',
                    jawaban: 'Buka menu Home lalu tekan tombol "Buat Laporan". '
                        'Isi formulir dengan lengkap dan lampirkan bukti jika ada.'),
                _FaqItem(
                    pertanyaan: 'Berapa lama proses tindak lanjut laporan?',
                    jawaban: 'Laporan akan ditindaklanjuti dalam 1×24 jam '
                        'oleh petugas yang bertugas.'),
                _FaqItem(
                    pertanyaan: 'Bagaimana cara mengecek status laporan?',
                    jawaban: 'Buka menu Riwayat untuk melihat semua laporan '
                        'dan status terkini.'),
                _FaqItem(
                    pertanyaan: 'Lupa kata sandi, apa yang harus dilakukan?',
                    jawaban: 'Tekan "Lupa Kata Sandi" di halaman login dan '
                        'ikuti instruksi yang dikirim ke email Anda.'),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: _border)),
                  child: Row(children: [
                    _iconBox(Icons.headset_mic_outlined),
                    const SizedBox(width: 14),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Hubungi Kami',
                              style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14, color: _textPri)),
                          const SizedBox(height: 2),
                          Text('Call Center: 110',
                              style: TextStyle(
                                  fontSize: 13, color: _textSec)),
                        ]),
                  ]),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ]),
      ),
    );
  }

  // ── Konfirmasi Keluar ──────────────────────────────────────────────────────
  void _showKonfirmasiKeluar() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _card,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20)),
        title: Text('Keluar dari Akun?',
            style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 18, color: _textPri)),
        content: Text(
            'Anda akan keluar dari aplikasi Polisi Pengaduan.',
            style: TextStyle(color: _textSec, fontSize: 14)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Batal',
                  style: TextStyle(
                      color: _textSec, fontWeight: FontWeight.w600))),
          ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);
                context.go('/login');
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.error,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10))),
              child: const Text('Ya, Keluar',
                  style: TextStyle(fontWeight: FontWeight.w700))),
        ],
      ),
    );
  }

  // ── UI Helpers ─────────────────────────────────────────────────────────────
  Widget _handle() => Container(
      width: 40, height: 4,
      decoration: BoxDecoration(
          color: _border, borderRadius: BorderRadius.circular(99)));

  Widget _iconBox(IconData icon, {
    Color? bg, Color color = _accent}) =>
      Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              color: bg ?? _iconBg,
              borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: color, size: 20));

  Widget _field(String label, TextEditingController ctrl, {
    TextInputType type = TextInputType.text,
    bool obscure = false,
    Widget? suffix,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                fontSize: 13, fontWeight: FontWeight.w600,
                color: _textSec)),
        const SizedBox(height: 6),
        TextField(
          controller: ctrl,
          keyboardType: type,
          obscureText: obscure,
          style: TextStyle(color: _textPri),
          decoration: InputDecoration(
            suffixIcon: suffix,
            contentPadding: const EdgeInsets.symmetric(
                horizontal: 14, vertical: 12),
            filled: true,
            fillColor: AppColors.surfaceContainerHigh,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: _border)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: _border)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: _accent, width: 2)),
          ),
        ),
      ],
    );
  }

  // ── Build ──────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: ListView(
        children: [
          // Header
          Container(
            color: AppColors.surfaceContainer,
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 12),
            child: SafeArea(
              bottom: false,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: _showPhotoOptions,
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: _iconBg,
                      backgroundImage: _profileImage != null
                          ? FileImage(_profileImage!) : null,
                      child: _profileImage == null
                          ? Icon(Icons.person,
                          size: 20, color: _accent)
                          : null,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text('POLISI\nPENGADUAN',
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w800,
                          color: _accent, letterSpacing: 0.5, height: 1.2)),
                  const Spacer(),
                  Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Icon(Icons.notifications_outlined,
                          color: _accent, size: 26)),
                ],
              ),
            ),
          ),

          const SizedBox(height: 28),

          // Avatar utama
          Center(
            child: GestureDetector(
              onTap: _showPhotoOptions,
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.surfaceContainerHigh,
                      boxShadow: [BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 12, offset: const Offset(0, 4))],
                    ),
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: _iconBg,
                      backgroundImage: _profileImage != null
                          ? FileImage(_profileImage!) : null,
                      child: _profileImage == null
                          ? Icon(Icons.person, size: 60, color: _accent)
                          : null,
                    ),
                  ),
                  Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                          color: _accent, shape: BoxShape.circle,
                          border: Border.all(
                              color: AppColors.surfaceContainerHigh, width: 2)),
                      child: Icon(Icons.camera_alt,
                          size: 16, color: AppColors.onPrimary)),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Nama
          Center(
              child: Text(_nama,
                  style: TextStyle(
                      fontSize: 24, fontWeight: FontWeight.w800,
                      color: _textPri))),
          const SizedBox(height: 6),

          // NIK badge
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 5),
              decoration: BoxDecoration(
                  color: _card,
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(color: _border)),
              child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.shield_outlined,
                        size: 14, color: _textSec),
                    const SizedBox(width: 5),
                    Text('NIK: $_nik',
                        style: TextStyle(
                            fontSize: 13, color: _textSec,
                            fontWeight: FontWeight.w500)),
                  ]),
            ),
          ),

          const SizedBox(height: 24),

          // Info cards + menu
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _InfoCard(icon: Icons.email_outlined,
                    label: 'Email', value: _email),
                const SizedBox(height: 12),
                _InfoCard(icon: Icons.phone_outlined,
                    label: 'Nomor Telepon', value: _noTelp),
                const SizedBox(height: 28),

                Text('Pengaturan',
                    style: TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w800,
                        color: _accent)),
                const SizedBox(height: 12),

                _MenuCard(children: [
                  _MenuRow(icon: Icons.edit_outlined,
                      label: 'Edit Profil', onTap: _showEditProfil),
                  Divider(height: 1, indent: 52, color: _border),
                  _MenuRow(icon: Icons.settings_outlined,
                      label: 'Pengaturan Akun', onTap: _showPengaturanAkun),
                  Divider(height: 1, indent: 52, color: _border),
                  _MenuRow(icon: Icons.help_outline,
                      label: 'Bantuan', onTap: _showBantuan),
                ]),
                const SizedBox(height: 12),

                _MenuCard(children: [
                  _MenuRow(icon: Icons.logout, label: 'Keluar',
                      isDestructive: true, showChevron: false,
                      onTap: _showKonfirmasiKeluar),
                ]),
                const SizedBox(height: 24),

                // Banner terlindungi
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      vertical: 28, horizontal: 20),
                  decoration: BoxDecoration(
                      color: _card,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: _border)),
                  child: Column(children: [
                    Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                            color: AppColors.surfaceContainerHigh,
                            shape: BoxShape.circle,
                            boxShadow: [BoxShadow(
                                color: _accent.withOpacity(0.2),
                                blurRadius: 12, offset: const Offset(0, 4))]),
                        child: Icon(Icons.verified_user_outlined,
                            size: 36, color: _accent.withOpacity(0.8))),
                    const SizedBox(height: 14),
                    Text('Akun Terlindungi',
                        style: TextStyle(
                            fontSize: 17, fontWeight: FontWeight.w800,
                            color: _textPri)),
                    const SizedBox(height: 6),
                    Text(
                        'Data Anda tersinkronisasi dengan\naman di sistem kepolisian pusat.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 13, color: _textSec, height: 1.5)),
                  ]),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 2),
    );
  }
}

// ── _InfoCard ──────────────────────────────────────────────────────────────────
class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label, value;
  const _InfoCard({
    required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.outlineVariant)),
      child: Row(children: [
        Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: AppColors.primary, size: 20)),
        const SizedBox(width: 14),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label,
              style: TextStyle(
                  fontSize: 12, color: AppColors.onSurfaceVariant)),
          const SizedBox(height: 2),
          Text(value,
              style: TextStyle(
                  fontSize: 15, fontWeight: FontWeight.w600,
                  color: AppColors.onSurface)),
        ]),
      ]),
    );
  }
}

// ── _MenuCard ──────────────────────────────────────────────────────────────────
class _MenuCard extends StatelessWidget {
  final List<Widget> children;
  const _MenuCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.outlineVariant)),
      child: Column(children: children),
    );
  }
}

// ── _MenuRow ───────────────────────────────────────────────────────────────────
class _MenuRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDestructive, showChevron;
  const _MenuRow({
    required this.icon, required this.label, required this.onTap,
    this.isDestructive = false, this.showChevron = true});

  @override
  Widget build(BuildContext context) {
    final color = isDestructive
        ? AppColors.error
        : AppColors.primary;
    final bgIcon = isDestructive
        ? AppColors.errorContainer
        : AppColors.primaryContainer;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(children: [
          Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: bgIcon,
                  borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, size: 20, color: color)),
          const SizedBox(width: 14),
          Expanded(
              child: Text(label,
                  style: TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w600,
                      color: isDestructive
                          ? AppColors.error
                          : AppColors.onSurface))),
          if (showChevron)
            Icon(Icons.chevron_right,
                color: AppColors.onSurfaceVariant, size: 20),
        ]),
      ),
    );
  }
}

// ── _SettingItem ───────────────────────────────────────────────────────────────
class _SettingItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? trailing;
  final VoidCallback onTap;
  const _SettingItem({
    required this.icon, required this.label,
    required this.onTap, this.trailing});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
            color: AppColors.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.outlineVariant)),
        child: Row(children: [
          Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: AppColors.primaryContainer,
                  borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: AppColors.primary, size: 20)),
          const SizedBox(width: 14),
          Expanded(
              child: Text(label,
                  style: TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w600,
                      color: AppColors.onSurface))),
          if (trailing != null)
            Text(trailing!,
                style: TextStyle(
                    fontSize: 13, color: AppColors.onSurfaceVariant)),
          const SizedBox(width: 4),
          Icon(Icons.chevron_right,
              color: AppColors.onSurfaceVariant, size: 20),
        ]),
      ),
    );
  }
}

// ── _FaqItem ───────────────────────────────────────────────────────────────────
class _FaqItem extends StatefulWidget {
  final String pertanyaan, jawaban;
  const _FaqItem({required this.pertanyaan, required this.jawaban});
  @override
  State<_FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<_FaqItem> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
          color: AppColors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.outlineVariant)),
      child: Column(children: [
        InkWell(
          onTap: () => setState(() => _open = !_open),
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 14),
            child: Row(children: [
              Expanded(
                  child: Text(widget.pertanyaan,
                      style: TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w600,
                          color: AppColors.onSurface))),
              Icon(
                  _open
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: AppColors.onSurfaceVariant),
            ]),
          ),
        ),
        if (_open)
          Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
              child: Text(widget.jawaban,
                  style: TextStyle(
                      fontSize: 13, color: AppColors.onSurfaceVariant,
                      height: 1.5))),
      ]),
    );
  }
}
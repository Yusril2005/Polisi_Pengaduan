import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/theme/app_colors.dart';

// ─── Dark Mode Color Constants ────────────────────────────────────────────────
class _DC {
  // Backgrounds
  static const bg           = Color(0xFF0D0F14); // page bg
  static const surface      = Color(0xFF161A22); // card/tile bg
  static const surfaceAlt   = Color(0xFF1E2330); // elevated surface
  static const overlay      = Color(0xFF252B38); // bottom sheet bg

  // Borders
  static const border       = Color(0xFF2A3144);
  static const borderLight  = Color(0xFF323A50);

  // Text
  static const textPrimary  = Color(0xFFEAECF0);
  static const textSecond   = Color(0xFF8B95A8);
  static const textHint     = Color(0xFF505A6E);

  // Accent (police blue)
  static const accent       = Color(0xFF4D7CFE);
  static const accentMuted  = Color(0xFF1E2D52); // accent bg tint

  // Status
  static const success      = Color(0xFF22C55E);
  static const successMuted = Color(0xFF0F2D1A);
  static const danger       = Color(0xFFEF4444);
  static const dangerMuted  = Color(0xFF2D0F0F);
  static const warning      = Color(0xFFF59E0B);
  static const warningMuted = Color(0xFF2D1F0A);

  // Nav
  static const navBg        = Color(0xFF12151D);
  static const navBorder    = Color(0xFF1E2330);
}

class AdminProfilScreen extends StatefulWidget {
  const AdminProfilScreen({super.key});

  @override
  State<AdminProfilScreen> createState() => _AdminProfilScreenState();
}

class _AdminProfilScreenState extends State<AdminProfilScreen> {
  File? _profileImage;
  final ImagePicker _picker = ImagePicker();

  String _nama       = 'Admin Polrestabes';
  String _nrp        = '82041256';
  String _jabatan    = 'Kepala Unit Reserse';
  String _satuan     = 'Polrestabes Makassar';
  String _statusKeamanan = 'Tingkat 4';
  String _masaJabatan    = '12 Tahun';

  // ── Image Picker ─────────────────────────────────────────────────────────────
  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? picked = await _picker.pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 512,
        maxHeight: 512,
      );
      if (picked != null) {
        setState(() => _profileImage = File(picked.path));
        if (mounted) _snack('Foto profil berhasil diperbarui', _DC.success);
      }
    } catch (e) {
      if (mounted) _snack('Gagal memilih foto: $e', _DC.danger);
    }
  }

  void _snack(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: const TextStyle(color: Colors.white)),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
    ));
  }

  // ── Bottom Sheet Builder ──────────────────────────────────────────────────────
  Widget _sheetHandle() => Container(
    width: 40, height: 4,
    decoration: BoxDecoration(
      color: _DC.borderLight,
      borderRadius: BorderRadius.circular(99),
    ),
  );

  Widget _sheetTitle(String title) => Text(
    title,
    style: const TextStyle(
      fontSize: 18, fontWeight: FontWeight.w800, color: _DC.textPrimary,
    ),
  );

  // ── Photo Options ─────────────────────────────────────────────────────────────
  void _showPhotoOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: _DC.overlay,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _sheetHandle(),
              const SizedBox(height: 16),
              _sheetTitle('Ganti Foto Profil'),
              const SizedBox(height: 16),
              _darkListTile(
                ctx: ctx,
                icon: Icons.camera_alt_outlined,
                title: 'Ambil Foto',
                subtitle: 'Gunakan kamera perangkat',
                onTap: () {
                  Navigator.pop(ctx);
                  _pickImage(ImageSource.camera);
                },
              ),
              _darkListTile(
                ctx: ctx,
                icon: Icons.photo_library_outlined,
                title: 'Pilih dari Galeri',
                subtitle: 'Pilih foto dari penyimpanan',
                onTap: () {
                  Navigator.pop(ctx);
                  _pickImage(ImageSource.gallery);
                },
              ),
              if (_profileImage != null)
                _darkListTile(
                  ctx: ctx,
                  icon: Icons.delete_outline,
                  title: 'Hapus Foto',
                  isDestructive: true,
                  onTap: () {
                    Navigator.pop(ctx);
                    setState(() => _profileImage = null);
                    _snack('Foto profil dihapus', _DC.textSecond);
                  },
                ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _darkListTile({
    required BuildContext ctx,
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    final iconColor = isDestructive ? _DC.danger : _DC.accent;
    final iconBg    = isDestructive ? _DC.dangerMuted : _DC.accentMuted;
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: iconBg,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: iconColor),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: isDestructive ? _DC.danger : _DC.textPrimary,
        ),
      ),
      subtitle: subtitle != null
          ? Text(subtitle,
          style: const TextStyle(color: _DC.textSecond, fontSize: 12))
          : null,
      onTap: onTap,
    );
  }

  // ── Pengaturan Akun ──────────────────────────────────────────────────────────
  void _showPengaturanAkun() {
    final namaCtrl    = TextEditingController(text: _nama);
    final nrpCtrl     = TextEditingController(text: _nrp);
    final jabatanCtrl = TextEditingController(text: _jabatan);
    final satuanCtrl  = TextEditingController(text: _satuan);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: _DC.overlay,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom,
          left: 20, right: 20, top: 20,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: _sheetHandle()),
              const SizedBox(height: 16),
              _sheetTitle('Pengaturan Akun'),
              const SizedBox(height: 20),
              _buildTextField(label: 'Nama Lengkap', controller: namaCtrl),
              const SizedBox(height: 14),
              _buildTextField(
                  label: 'NRP',
                  controller: nrpCtrl,
                  keyboardType: TextInputType.number),
              const SizedBox(height: 14),
              _buildTextField(label: 'Jabatan', controller: jabatanCtrl),
              const SizedBox(height: 14),
              _buildTextField(label: 'Satuan Kerja', controller: satuanCtrl),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _nama    = namaCtrl.text.trim().isEmpty    ? _nama    : namaCtrl.text.trim();
                      _nrp     = nrpCtrl.text.trim().isEmpty     ? _nrp     : nrpCtrl.text.trim();
                      _jabatan = jabatanCtrl.text.trim().isEmpty ? _jabatan : jabatanCtrl.text.trim();
                      _satuan  = satuanCtrl.text.trim().isEmpty  ? _satuan  : satuanCtrl.text.trim();
                    });
                    Navigator.pop(ctx);
                    _snack('Akun berhasil diperbarui', _DC.success);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _DC.accent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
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

  // ── Riwayat Aktivitas ─────────────────────────────────────────────────────────
  void _showRiwayatAktivitas() {
    final List<Map<String, String>> riwayat = [
      {'aksi': 'Login ke sistem',                        'waktu': 'Hari ini, 10:37',        'icon': 'login'},
      {'aksi': 'Memproses laporan #LP-2024-0892',        'waktu': 'Hari ini, 09:15',        'icon': 'report'},
      {'aksi': 'Mengubah status laporan #LP-2024-0881',  'waktu': 'Kemarin, 16:42',         'icon': 'edit'},
      {'aksi': 'Menambah pengguna baru',                 'waktu': 'Kemarin, 14:20',         'icon': 'person_add'},
      {'aksi': 'Mengekspor data laporan bulanan',        'waktu': '12 Jun 2024, 11:05',     'icon': 'download'},
      {'aksi': 'Memperbarui pengaturan sistem',          'waktu': '11 Jun 2024, 08:30',     'icon': 'settings'},
    ];

    final iconMap = {
      'login':      Icons.login,
      'report':     Icons.description_outlined,
      'edit':       Icons.edit_outlined,
      'person_add': Icons.person_add_outlined,
      'download':   Icons.download_outlined,
      'settings':   Icons.settings_outlined,
    };

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: _DC.overlay,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.65,
        maxChildSize: 0.92,
        minChildSize: 0.4,
        expand: false,
        builder: (_, scrollCtrl) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              child: Column(
                children: [
                  _sheetHandle(),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: _sheetTitle('Riwayat Aktivitas Admin'),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: _DC.border),
            Expanded(
              child: ListView.separated(
                controller: scrollCtrl,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                itemCount: riwayat.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) {
                  final item = riwayat[i];
                  return Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: _DC.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: _DC.border),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: _DC.accentMuted,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            iconMap[item['icon']] ?? Icons.info_outline,
                            color: _DC.accent,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item['aksi']!,
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: _DC.textPrimary)),
                              const SizedBox(height: 4),
                              Text(item['waktu']!,
                                  style: const TextStyle(
                                      fontSize: 12, color: _DC.textSecond)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Log Keamanan ──────────────────────────────────────────────────────────────
  void _showLogKeamanan() {
    final List<Map<String, dynamic>> logs = [
      {'tipe': 'Berhasil',   'pesan': 'Login berhasil dari perangkat Android',   'waktu': 'Hari ini, 10:37',     'ip': '192.168.1.105', 'isSuccess': true},
      {'tipe': 'Peringatan', 'pesan': 'Percobaan login dengan kata sandi salah', 'waktu': 'Kemarin, 22:14',      'ip': '103.56.21.88',  'isSuccess': false},
      {'tipe': 'Berhasil',   'pesan': 'Sesi login diperbarui',                  'waktu': 'Kemarin, 08:00',      'ip': '192.168.1.105', 'isSuccess': true},
      {'tipe': 'Peringatan', 'pesan': 'Akses ditolak: hak tidak mencukupi',     'waktu': '12 Jun 2024, 17:30',  'ip': '10.0.0.42',     'isSuccess': false},
      {'tipe': 'Berhasil',   'pesan': 'Kata sandi berhasil diubah',             'waktu': '10 Jun 2024, 09:55',  'ip': '192.168.1.105', 'isSuccess': true},
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: _DC.overlay,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.65,
        maxChildSize: 0.92,
        minChildSize: 0.4,
        expand: false,
        builder: (_, scrollCtrl) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              child: Column(
                children: [
                  _sheetHandle(),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: _sheetTitle('Log Keamanan'),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: _DC.border),
            Expanded(
              child: ListView.separated(
                controller: scrollCtrl,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                itemCount: logs.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) {
                  final log = logs[i];
                  final bool ok = log['isSuccess'] as bool;
                  return Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: _DC.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                          color: ok
                              ? const Color(0xFF16A34A).withOpacity(0.35)
                              : const Color(0xFFDC2626).withOpacity(0.35)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: ok ? _DC.successMuted : _DC.dangerMuted,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            ok
                                ? Icons.check_circle_outline
                                : Icons.warning_amber_outlined,
                            color: ok ? _DC.success : _DC.danger,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: ok
                                          ? _DC.successMuted
                                          : _DC.dangerMuted,
                                      borderRadius: BorderRadius.circular(99),
                                    ),
                                    child: Text(
                                      log['tipe']!,
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color:
                                        ok ? _DC.success : _DC.danger,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(log['pesan']!,
                                  style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: _DC.textPrimary)),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(Icons.access_time,
                                      size: 12, color: _DC.textHint),
                                  const SizedBox(width: 4),
                                  Text(log['waktu']!,
                                      style: const TextStyle(
                                          fontSize: 11,
                                          color: _DC.textSecond)),
                                  const SizedBox(width: 12),
                                  const Icon(Icons.router_outlined,
                                      size: 12, color: _DC.textHint),
                                  const SizedBox(width: 4),
                                  Text(log['ip']!,
                                      style: const TextStyle(
                                          fontSize: 11,
                                          color: _DC.textSecond)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Konfirmasi Keluar ─────────────────────────────────────────────────────────
  void _showKonfirmasiKeluar() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _DC.overlay,
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Keluar dari Akun?',
          style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 18,
              color: _DC.textPrimary),
        ),
        content: const Text(
          'Anda akan keluar dari sesi admin. Pastikan semua pekerjaan telah disimpan.',
          style: TextStyle(color: _DC.textSecond, fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal',
                style: TextStyle(
                    color: _DC.textSecond, fontWeight: FontWeight.w600)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.go('/login');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _DC.danger,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Ya, Keluar',
                style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  // ── Text Field Builder ────────────────────────────────────────────────────────
  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: _DC.textSecond)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: const TextStyle(color: _DC.textPrimary),
          decoration: InputDecoration(
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            filled: true,
            fillColor: _DC.surfaceAlt,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: _DC.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: _DC.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: _DC.accent, width: 2),
            ),
          ),
        ),
      ],
    );
  }

  // ── BUILD ─────────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _DC.bg,
      body: ListView(
        children: [
          // ── Header bar
          Container(
            color: _DC.navBg,
            padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: SafeArea(
              bottom: false,
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: _DC.accentMuted,
                    child: const Icon(Icons.admin_panel_settings,
                        size: 18, color: _DC.accent),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'POLISI PENGADUAN',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: _DC.accent,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const Spacer(),
                  const Icon(Icons.notifications_outlined,
                      color: _DC.textSecond, size: 24),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                // ── Avatar
                GestureDetector(
                  onTap: _showPhotoOptions,
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border:
                          Border.all(color: _DC.accent, width: 3),
                        ),
                        child: CircleAvatar(
                          radius: 52,
                          backgroundColor: _DC.accentMuted,
                          backgroundImage: _profileImage != null
                              ? FileImage(_profileImage!)
                              : null,
                          child: _profileImage == null
                              ? const Icon(Icons.admin_panel_settings,
                              size: 52, color: _DC.accent)
                              : null,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: _DC.accent,
                          shape: BoxShape.circle,
                          border:
                          Border.all(color: _DC.bg, width: 2),
                        ),
                        child: const Icon(Icons.camera_alt,
                            size: 14, color: Colors.white),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Ketuk untuk ganti foto',
                  style: TextStyle(fontSize: 12, color: _DC.textHint),
                ),

                const SizedBox(height: 10),

                // ── Nama
                Text(
                  _nama,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: _DC.textPrimary,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  'NRP: $_nrp',
                  style: const TextStyle(fontSize: 14, color: _DC.textSecond),
                ),

                const SizedBox(height: 12),

                // ── Badge row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: _DC.accent,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        _jabatan,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: _DC.surface,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: _DC.border),
                      ),
                      child: Text(
                        _satuan,
                        style: const TextStyle(
                          fontSize: 12,
                          color: _DC.textSecond,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // ── Status cards
                Row(
                  children: [
                    Expanded(
                      child: _StatusCard(
                        icon: Icons.security,
                        label: 'Status Keamanan',
                        value: _statusKeamanan,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatusCard(
                        icon: Icons.calendar_today_outlined,
                        label: 'Masa Jabatan',
                        value: _masaJabatan,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // ── Section label
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'PENGATURAN SISTEM',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: _DC.accent,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                _MenuTile(
                  icon: Icons.settings_outlined,
                  label: 'Pengaturan Akun',
                  subtitle: 'Edit nama, NRP, jabatan',
                  onTap: _showPengaturanAkun,
                ),
                const SizedBox(height: 10),
                _MenuTile(
                  icon: Icons.history,
                  label: 'Riwayat Aktivitas Admin',
                  subtitle: 'Lihat aktivitas terakhir',
                  onTap: _showRiwayatAktivitas,
                ),
                const SizedBox(height: 10),
                _MenuTile(
                  icon: Icons.lock_outline,
                  label: 'Log Keamanan',
                  subtitle: 'Pantau akses & ancaman',
                  onTap: _showLogKeamanan,
                ),
                const SizedBox(height: 10),
                _MenuTile(
                  icon: Icons.logout,
                  label: 'Keluar',
                  isDestructive: true,
                  onTap: _showKonfirmasiKeluar,
                ),

                const SizedBox(height: 24),

                // ── Footer
                const Text(
                  'Aplikasi Resmi Kepolisian Negara Republik Indonesia',
                  style:
                  TextStyle(fontSize: 11, color: _DC.textHint),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                const Text(
                  'Versi 4.2.0-STABLE',
                  style: TextStyle(fontSize: 11, color: _DC.textHint),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const _AdminBottomNavStandalone(currentIndex: 2),
    );
  }
}

// ─── Sub-widgets ───────────────────────────────────────────────────────────────

class _StatusCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatusCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: _DC.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _DC.border),
      ),
      child: Column(
        children: [
          Icon(icon, color: _DC.accent, size: 26),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: _DC.textSecond),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: _DC.accent,
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? subtitle;
  final VoidCallback onTap;
  final bool isDestructive;

  const _MenuTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.subtitle,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: _DC.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _DC.border),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isDestructive ? _DC.dangerMuted : _DC.accentMuted,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 20,
                color: isDestructive ? _DC.danger : _DC.accent,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isDestructive
                          ? _DC.danger
                          : _DC.textPrimary,
                    ),
                  ),
                  if (subtitle != null && !isDestructive) ...[
                    const SizedBox(height: 2),
                    Text(subtitle!,
                        style: const TextStyle(
                            fontSize: 12, color: _DC.textSecond)),
                  ],
                ],
              ),
            ),
            if (!isDestructive)
              const Icon(Icons.chevron_right,
                  color: _DC.textHint, size: 20),
          ],
        ),
      ),
    );
  }
}

class _AdminBottomNavStandalone extends StatelessWidget {
  final int currentIndex;
  const _AdminBottomNavStandalone({required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: _DC.navBg,
        border: Border(top: BorderSide(color: _DC.navBorder)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home_outlined,
                label: 'Home',
                active: currentIndex == 0,
                onTap: () => context.go('/admin'),
              ),
              _NavItem(
                icon: Icons.description_outlined,
                label: 'Reports',
                active: currentIndex == 1,
                onTap: () => context.go('/admin'),
              ),
              _NavItem(
                icon: Icons.person_outline,
                label: 'Profile',
                active: currentIndex == 2,
                onTap: () => context.go('/admin-profil'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        decoration: active
            ? BoxDecoration(
          color: _DC.accent,
          borderRadius: BorderRadius.circular(999),
        )
            : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                color: active ? Colors.white : _DC.textHint),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: active ? Colors.white : _DC.textHint,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
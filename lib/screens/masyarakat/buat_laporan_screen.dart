import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/bottom_nav_bar.dart';

class BuatLaporanScreen extends StatefulWidget {
  const BuatLaporanScreen({super.key});
  @override
  State<BuatLaporanScreen> createState() => _BuatLaporanScreenState();
}

class _BuatLaporanScreenState extends State<BuatLaporanScreen> {
  final _judulCtrl = TextEditingController();
  final _deskCtrl  = TextEditingController();
  String? _kategori;
  bool _loading = false;
  bool _success = false;

  // Foto bukti — maksimal 4 foto
  final List<File> _fotos = [];
  final ImagePicker _picker = ImagePicker();

  final List<Map<String, String>> _kategoriList = [
    {'value': 'pencurian',  'label': 'Pencurian'},
    {'value': 'kecelakaan', 'label': 'Kecelakaan'},
    {'value': 'kehilangan', 'label': 'Kehilangan'},
    {'value': 'gangguan',   'label': 'Gangguan Keamanan'},
    {'value': 'lainnya',    'label': 'Lainnya'},
  ];

  @override
  void dispose() {
    _judulCtrl.dispose();
    _deskCtrl.dispose();
    super.dispose();
  }

  // ── Foto ────────────────────────────────────────────────────────────────────

  void _showFotoOptions() {
    if (_fotos.length >= 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Maksimal 4 foto bukti'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFD1D5DB),
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Tambah Foto Bukti',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1A1A2E)),
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEF2FF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.camera_alt_outlined,
                      color: AppColors.primary),
                ),
                title: const Text('Ambil Foto',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: const Text('Gunakan kamera perangkat'),
                onTap: () {
                  Navigator.pop(ctx);
                  _pickFoto(ImageSource.camera);
                },
              ),
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEF2FF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.photo_library_outlined,
                      color: AppColors.primary),
                ),
                title: const Text('Pilih dari Galeri',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: const Text('Pilih foto dari penyimpanan'),
                onTap: () {
                  Navigator.pop(ctx);
                  _pickFoto(ImageSource.gallery);
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickFoto(ImageSource source) async {
    try {
      final XFile? picked = await _picker.pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 1024,
        maxHeight: 1024,
      );
      if (picked != null) {
        setState(() => _fotos.add(File(picked.path)));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal memilih foto: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  void _hapusFoto(int index) {
    setState(() => _fotos.removeAt(index));
  }

  // ── Submit ──────────────────────────────────────────────────────────────────

  Future<void> _submit() async {
    if (_judulCtrl.text.isEmpty ||
        _kategori == null ||
        _deskCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harap lengkapi semua field!'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _loading = false;
      _success = true;
    });
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _success = false);
      _judulCtrl.clear();
      _deskCtrl.clear();
      setState(() {
        _kategori = null;
        _fotos.clear();
      });
    }
  }

  // ── Build ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface.withOpacity(0.8),
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: CircleAvatar(
            backgroundColor: AppColors.primaryFixed,
            child: const Icon(Icons.person,
                color: AppColors.primary, size: 20),
          ),
        ),
        title: const Text(
          'POLISI PENGADUAN',
          style: TextStyle(
              color: AppColors.primary, fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined,
                color: AppColors.primary),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(
              'Sampaikan Laporan Anda',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.primary, fontWeight: FontWeight.bold),
            ),
            Text(
              'Laporan Anda akan segera diproses oleh unit terkait.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.onSurfaceVariant),
            ),
            const SizedBox(height: 24),

            // ── Judul Laporan ─────────────────────────────────────────────────
            _SectionLabel('Judul Laporan'),
            _InputField(
              controller: _judulCtrl,
              hint: 'Misal: Kehilangan Motor di Parkiran',
            ),
            const SizedBox(height: 20),

            // ── Kategori ──────────────────────────────────────────────────────
            _SectionLabel('Kategori Kejadian'),
            _DropdownField(
              value: _kategori,
              items: _kategoriList,
              onChanged: (v) => setState(() => _kategori = v),
            ),
            const SizedBox(height: 20),

            // ── Deskripsi ─────────────────────────────────────────────────────
            _SectionLabel('Deskripsi Laporan'),
            Container(
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius:
                const BorderRadius.vertical(top: Radius.circular(8)),
                border: const Border(
                    bottom: BorderSide(
                        color: AppColors.outlineVariant, width: 2)),
              ),
              child: TextField(
                controller: _deskCtrl,
                maxLines: 5,
                decoration: const InputDecoration(
                  hintText:
                  'Ceritakan detail kejadian secara kronologis...',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(16),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ── Unggah Foto Bukti ─────────────────────────────────────────────
            _SectionLabel('Unggah Foto Bukti'),
            _buildFotoGrid(),
            const SizedBox(height: 6),
            Text(
              '${_fotos.length}/4 foto ditambahkan',
              style: const TextStyle(
                  fontSize: 12, color: Color(0xFF9CA3AF)),
            ),
            const SizedBox(height: 20),

            // ── Lokasi Kejadian ───────────────────────────────────────────────
            _SectionLabel('Lokasi Kejadian'),
            _MapPreview(),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                shape: const StadiumBorder(),
                minimumSize: const Size(double.infinity, 44),
              ),
              icon: const Icon(Icons.my_location, size: 16),
              label: const Text('Gunakan Lokasi Saat Ini'),
            ),
            const SizedBox(height: 24),

            // ── Submit ────────────────────────────────────────────────────────
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton.icon(
                onPressed: _loading ? null : _submit,
                style: FilledButton.styleFrom(
                  backgroundColor: _success
                      ? AppColors.tertiaryContainer
                      : AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: const StadiumBorder(),
                ),
                icon: _loading
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                      color: Colors.white, strokeWidth: 2),
                )
                    : Icon(_success
                    ? Icons.check_circle
                    : Icons.send),
                label: Text(
                  _loading
                      ? 'Mengirim...'
                      : _success
                      ? 'Berhasil Terkirim!'
                      : 'Kirim Laporan',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                'Dengan mengirimkan laporan, Anda menyatakan bahwa\ninformasi di atas adalah benar.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.onSurfaceVariant),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 1),
    );
  }

  // ── Grid foto bukti ──────────────────────────────────────────────────────────

  Widget _buildFotoGrid() {
    // Tampilkan foto yang sudah dipilih + 1 kotak tambah (jika < 4)
    final int totalSlot = _fotos.length < 4 ? _fotos.length + 1 : 4;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: totalSlot,
      itemBuilder: (_, i) {
        // Slot terakhir = tombol tambah (jika foto < 4)
        if (i == _fotos.length) {
          return _TambahFotoBox(onTap: _showFotoOptions);
        }
        // Slot foto yang sudah dipilih
        return _FotoPreviewBox(
          file: _fotos[i],
          onHapus: () => _hapusFoto(i),
        );
      },
    );
  }
}

// ── Widgets ────────────────────────────────────────────────────────────────────

class _TambahFotoBox extends StatelessWidget {
  final VoidCallback onTap;
  const _TambahFotoBox({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: 1,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.primary.withOpacity(0.4),
              style: BorderStyle.solid,
              width: 1.5,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFEEF2FF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.add_a_photo_outlined,
                  size: 28,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Tambah Foto',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FotoPreviewBox extends StatelessWidget {
  final File file;
  final VoidCallback onHapus;
  const _FotoPreviewBox({required this.file, required this.onHapus});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: AspectRatio(
            aspectRatio: 1,
            child: Image.file(file, fit: BoxFit.cover),
          ),
        ),
        // Tombol hapus
        Positioned(
          top: 4,
          right: 4,
          child: GestureDetector(
            onTap: onHapus,
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: const Color(0xFFDC2626),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.5),
              ),
              child: const Icon(Icons.close,
                  color: Colors.white, size: 14),
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 6, left: 4),
    child: Text(
      text,
      style: const TextStyle(
        color: AppColors.primary,
        fontWeight: FontWeight.w600,
        fontSize: 14,
        letterSpacing: 0.1,
      ),
    ),
  );
}

class _InputField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  const _InputField({required this.controller, required this.hint});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        border: Border(
            bottom: BorderSide(
                color: AppColors.outlineVariant, width: 2)),
      ),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }
}

class _DropdownField extends StatelessWidget {
  final String? value;
  final List<Map<String, String>> items;
  final ValueChanged<String?> onChanged;
  const _DropdownField(
      {required this.value,
        required this.items,
        required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
        border: Border(
            bottom: BorderSide(
                color: AppColors.outlineVariant, width: 2)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: const Text('Pilih Kategori'),
          isExpanded: true,
          icon: const Icon(Icons.arrow_drop_down),
          items: items
              .map((e) => DropdownMenuItem(
            value: e['value'],
            child: Text(e['label']!),
          ))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _MapPreview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        height: 180,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              color: AppColors.surfaceContainerHigh,
              child: const Icon(Icons.map_outlined,
                  size: 64, color: AppColors.outlineVariant),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.4),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 12,
              left: 12,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.location_on,
                        color: AppColors.error, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Jl. Jendral Sudirman No. 45, Jakarta Selatan',
                        style: Theme.of(context).textTheme.bodySmall,
                        overflow: TextOverflow.ellipsis,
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
}
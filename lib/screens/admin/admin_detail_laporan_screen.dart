import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';

class AdminDetailLaporanScreen extends StatefulWidget {
  const AdminDetailLaporanScreen({super.key});
  @override
  State<AdminDetailLaporanScreen> createState() => _AdminDetailLaporanScreenState();
}

class _AdminDetailLaporanScreenState extends State<AdminDetailLaporanScreen> {
  String _status = 'Diproses';

  void _showStatusModal() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => _StatusModalDetail(
        currentStatus: _status,
        onSave: (newStatus) {
          setState(() => _status = newStatus);
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Status diubah ke: $newStatus')));
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => context.go('/admin'),
        ),
        title: const Text('DETAIL LAPORAN',
            style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w800,
                fontSize: 16)),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined,
                color: AppColors.primary),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status & ID
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.circle, size: 8, color: Colors.white),
                      const SizedBox(width: 6),
                      Text(_status.toUpperCase(),
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                const Text('ID: #POL-88291',
                    style: TextStyle(
                        fontSize: 11, color: AppColors.onSurfaceVariant)),
              ],
            ),
            const SizedBox(height: 12),

            // Judul
            const Text(
              'Pencurian Kendaraan Bermotor di Area Parkir Pasar',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.onSurface),
            ),
            const SizedBox(height: 16),

            // Foto
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 200,
                width: double.infinity,
                color: AppColors.surfaceContainerHigh,
                child: const Icon(Icons.image_outlined,
                    size: 64, color: AppColors.outlineVariant),
              ),
            ),
            const SizedBox(height: 20),

            // Kategori
            _InfoRow(
              icon: Icons.category_outlined,
              label: 'Kategori',
              value: 'Kriminal',
            ),
            const SizedBox(height: 16),

            // Tanggal
            _InfoRow(
              icon: Icons.calendar_today_outlined,
              label: 'Tanggal',
              value: '24 Okt 2023, 14:30',
            ),
            const SizedBox(height: 16),

            // Lokasi Kejadian
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primaryContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.location_on_outlined,
                        color: AppColors.primary, size: 20),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('LOKASI KEJADIAN',
                            style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: AppColors.onSurfaceVariant,
                                letterSpacing: 0.5)),
                        SizedBox(height: 4),
                        Text(
                          'Pasar Kliwon, Jl. Gajah Mada No. 12, Semarang Tengah, Jawa Kota.',
                          style: TextStyle(
                              fontSize: 13, color: AppColors.onSurface),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Map placeholder
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 140,
                width: double.infinity,
                color: AppColors.surfaceContainerHigh,
                child: const Center(
                  child: Icon(Icons.location_on,
                      size: 40, color: AppColors.primary),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Deskripsi
            Text('Deskripsi Kejadian',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.primary, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text(
              'Saya memarkirkan motor Honda Vario Hitam (H 1234 AB) di area parkir timur pada jam 14:00. Saat kembali setelah belanja jam 14:30, motor sudah tidak ada di tempat semula. Tukang parkir sedang tidak berada di lokasi saat kejadian. Terdapat CCTV di dekat gerbang keluar pasar.',
              style: TextStyle(
                  fontSize: 14,
                  color: AppColors.onSurface,
                  height: 1.6),
            ),
            const SizedBox(height: 20),

            // Catatan Petugas
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.shield_outlined,
                            color: Colors.white, size: 18),
                      ),
                      const SizedBox(width: 10),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('CATATAN PETUGAS',
                              style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.onSurfaceVariant,
                                  letterSpacing: 0.5)),
                          Text('Inspektur Satu (Iptu) Bambang Hermawan',
                              style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.onSurface,
                                  fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      '"Laporan telah kami terima dan saat ini tim opsnal sedang melakukan koordinasi dengan pihak pengelola pasar untuk pengecekan rekaman CCTV di titik keluar. Mohon pelapor tetap standby untuk dimintai keterangan lebih lanjut jika diperlukan."',
                      style: TextStyle(
                          fontSize: 13,
                          color: AppColors.onSurface,
                          fontStyle: FontStyle.italic,
                          height: 1.5),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Diperbarui pada 24 Okt, 16:00',
                          style: TextStyle(
                              fontSize: 11,
                              color: AppColors.onSurfaceVariant)),
                      Row(
                        children: [
                          const Icon(Icons.verified_outlined,
                              size: 14, color: AppColors.primary),
                          const SizedBox(width: 4),
                          const Text('Terverifikasi',
                              style: TextStyle(
                                  fontSize: 11,
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Tombol Ubah Status
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _showStatusModal,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                icon: const Icon(Icons.edit),
                label: const Text('Ubah Status Laporan',
                    style: TextStyle(
                        fontSize: 15, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _AdminBottomNavDetail(),
    );
  }
}

// ─── Info Row ─────────────────────────────────────────────────────────────────
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label, value;
  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(
                    fontSize: 12, color: AppColors.onSurfaceVariant)),
            Text(value,
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w600)),
          ],
        ),
      ],
    );
  }
}

// ─── Status Modal ─────────────────────────────────────────────────────────────
class _StatusModalDetail extends StatefulWidget {
  final String currentStatus;
  final ValueChanged<String> onSave;
  const _StatusModalDetail({required this.currentStatus, required this.onSave});
  @override
  State<_StatusModalDetail> createState() => __StatusModalDetailState();
}

class __StatusModalDetailState extends State<_StatusModalDetail> {
  late String _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.currentStatus;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 16, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Ubah Status Laporan',
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.bold)),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                _StatusOption(
                  icon: Icons.new_releases_outlined,
                  iconBg: AppColors.errorContainer,
                  iconColor: AppColors.onErrorContainer,
                  title: 'Laporan Baru',
                  subtitle: 'Belum diperiksa petugas',
                  value: 'Baru',
                  selected: _selected,
                  onTap: () => setState(() => _selected = 'Baru'),
                ),
                const SizedBox(height: 8),
                _StatusOption(
                  icon: Icons.sync,
                  iconBg: AppColors.primaryContainer,
                  iconColor: AppColors.onPrimaryContainer,
                  title: 'Sedang Diproses',
                  subtitle: 'Dalam tahap investigasi',
                  value: 'Diproses',
                  selected: _selected,
                  onTap: () => setState(() => _selected = 'Diproses'),
                ),
                const SizedBox(height: 8),
                _StatusOption(
                  icon: Icons.check_circle_outline,
                  iconBg: AppColors.surfaceContainerHighest,
                  iconColor: AppColors.onSurface,
                  title: 'Laporan Selesai',
                  subtitle: 'Tindakan telah diselesaikan',
                  value: 'Selesai',
                  selected: _selected,
                  onTap: () => setState(() => _selected = 'Selesai'),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8))),
                    child: const Text('Batal'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: () => widget.onSave(_selected),
                    style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8))),
                    child: const Text('Simpan Perubahan'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusOption extends StatelessWidget {
  final IconData icon;
  final Color iconBg, iconColor;
  final String title, subtitle, value, selected;
  final VoidCallback onTap;

  const _StatusOption({
    required this.icon, required this.iconBg, required this.iconColor,
    required this.title, required this.subtitle, required this.value,
    required this.selected, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final active = value == selected;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: active ? AppColors.primary : AppColors.outlineVariant,
              width: active ? 2 : 1),
          color: active
              ? AppColors.primary.withOpacity(0.05)
              : Colors.transparent,
        ),
        child: Row(
          children: [
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: active ? AppColors.primary : AppColors.onSurface)),
                  Text(subtitle,
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.onSurfaceVariant)),
                ],
              ),
            ),
            if (active)
              const Icon(Icons.check_circle,
                  color: AppColors.primary, size: 20),
          ],
        ),
      ),
    );
  }
}

// ─── Admin Bottom Nav Detail ──────────────────────────────────────────────────
class _AdminBottomNavDetail extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainer,
        border: Border(top: BorderSide(color: AppColors.outlineVariant)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                  icon: Icons.home_outlined, label: 'Home',
                  active: false,
                  onTap: () => context.go('/admin')),
              _NavItem(
                  icon: Icons.description_outlined, label: 'Reports',
                  active: true,
                  onTap: () => context.go('/detail-laporan-admin')),
              _NavItem(
                  icon: Icons.person_outline, label: 'Profile',
                  active: false,
                  onTap: () => context.go('/admin-profil')),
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
    required this.icon, required this.label,
    required this.active, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        decoration: active ? BoxDecoration(
          color: AppColors.primaryContainer,
          borderRadius: BorderRadius.circular(999),
        ) : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                color: active
                    ? AppColors.onPrimaryContainer
                    : AppColors.onSurfaceVariant),
            Text(label,
                style: TextStyle(
                    fontSize: 11,
                    color: active
                        ? AppColors.onPrimaryContainer
                        : AppColors.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }
}
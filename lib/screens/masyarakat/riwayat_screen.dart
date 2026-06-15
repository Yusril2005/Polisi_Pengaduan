import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../models/laporan_model.dart';
import '../../widgets/bottom_nav_bar.dart';

class RiwayatScreen extends StatefulWidget {
  const RiwayatScreen({super.key});
  @override
  State<RiwayatScreen> createState() => _RiwayatScreenState();
}

class _RiwayatScreenState extends State<RiwayatScreen> {
  final _searchCtrl = TextEditingController();
  StatusLaporan? _filterStatus;
  String _query = '';

  List<LaporanModel> get _filtered => dummyLaporan.where((l) {
    final matchQ = _query.isEmpty ||
        l.judul.toLowerCase().contains(_query.toLowerCase()) ||
        l.id.toLowerCase().contains(_query.toLowerCase());
    final matchS = _filterStatus == null || l.status == _filterStatus;
    return matchQ && matchS;
  }).toList();

  @override
  void dispose() { _searchCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface.withOpacity(0.8),
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: CircleAvatar(
            backgroundColor: AppColors.outlineVariant,
            child: const Icon(Icons.person, size: 20, color: AppColors.onSurface),
          ),
        ),
        title: const Text('POLISI PENGADUAN',
            style: TextStyle(
                color: AppColors.primary, fontWeight: FontWeight.w800)),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: AppColors.primary),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Riwayat Laporan',
                    style: Theme.of(context).textTheme.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),

                // Search bar
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: TextField(
                          controller: _searchCtrl,
                          onChanged: (v) => setState(() => _query = v),
                          decoration: const InputDecoration(
                            hintText: 'Cari nomor tiket atau judul...',
                            prefixIcon: Icon(Icons.search, color: AppColors.outline),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.tune, color: AppColors.onSurfaceVariant),
                        onPressed: _showFilterSheet,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Filter chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _FilterChip(
                        label: 'Semua',
                        active: _filterStatus == null,
                        onTap: () => setState(() => _filterStatus = null),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: 'Menunggu',
                        active: _filterStatus == StatusLaporan.menunggu,
                        onTap: () => setState(
                                () => _filterStatus = StatusLaporan.menunggu),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: 'Diproses',
                        active: _filterStatus == StatusLaporan.diproses,
                        onTap: () => setState(
                                () => _filterStatus = StatusLaporan.diproses),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: 'Selesai',
                        active: _filterStatus == StatusLaporan.selesai,
                        onTap: () => setState(
                                () => _filterStatus = StatusLaporan.selesai),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: 'Ditolak',
                        active: _filterStatus == StatusLaporan.ditolak,
                        onTap: () => setState(
                                () => _filterStatus = StatusLaporan.ditolak),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // List
          Expanded(
            child: _filtered.isEmpty
                ? _EmptyState()
                : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
              itemCount: _filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, i) => _LaporanCard(
                laporan: _filtered[i],
                onTap: () => context.go('/buat-laporan'),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 1),
    );
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Filter Status',
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ...StatusLaporan.values.map((s) => ListTile(
              leading: _StatusBadge(status: s),
              title: Text(_statusLabel(s)),
              trailing: _filterStatus == s
                  ? const Icon(Icons.check, color: AppColors.primary)
                  : null,
              onTap: () {
                setState(() => _filterStatus = s);
                Navigator.pop(context);
              },
            )),
            ListTile(
              leading: const Icon(Icons.clear_all, color: AppColors.outline),
              title: const Text('Semua'),
              trailing: _filterStatus == null
                  ? const Icon(Icons.check, color: AppColors.primary)
                  : null,
              onTap: () {
                setState(() => _filterStatus = null);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

String _statusLabel(StatusLaporan s) {
  switch (s) {
    case StatusLaporan.menunggu: return 'Menunggu Verifikasi';
    case StatusLaporan.diproses: return 'Diproses';
    case StatusLaporan.selesai:  return 'Selesai';
    case StatusLaporan.ditolak:  return 'Ditolak';
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _FilterChip({
    required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: active ? AppColors.primaryContainer : AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(999),
          border: active ? null : Border.all(color: AppColors.outlineVariant),
        ),
        child: Text(label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: active
                  ? AppColors.onPrimaryContainer
                  : AppColors.onSurfaceVariant,
            )),
      ),
    );
  }
}

class _LaporanCard extends StatelessWidget {
  final LaporanModel laporan;
  final VoidCallback onTap;
  const _LaporanCard({required this.laporan, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.outlineVariant),
          boxShadow: [BoxShadow(
              color: Colors.black.withOpacity(0.03), blurRadius: 4)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(laporan.id,
                    style: const TextStyle(
                        fontSize: 11, color: AppColors.outline)),
                _StatusBadge(status: laporan.status),
              ],
            ),
            const SizedBox(height: 8),
            Text(laporan.judul,
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text(laporan.deskripsi,
                maxLines: 2, overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: AppColors.onSurfaceVariant)),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.calendar_today,
                    size: 14, color: AppColors.outline),
                const SizedBox(width: 4),
                Text(laporan.tanggal,
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.outline)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final StatusLaporan status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg; Color fg; IconData icon;
    switch (status) {
      case StatusLaporan.selesai:
        bg = const Color(0xFFDCFCE7); fg = const Color(0xFF166534);
        icon = Icons.check_circle;
        break;
      case StatusLaporan.diproses:
        bg = const Color(0xFFDBEAFE); fg = const Color(0xFF1E40AF);
        icon = Icons.sync;
        break;
      case StatusLaporan.menunggu:
        bg = const Color(0xFFFEF9C3); fg = const Color(0xFF854D0E);
        icon = Icons.pending;
        break;
      case StatusLaporan.ditolak:
        bg = const Color(0xFFFEE2E2); fg = const Color(0xFF991B1B);
        icon = Icons.cancel;
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
          color: bg, borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: fg),
          const SizedBox(width: 4),
          Text(_statusLabel(status),
              style: TextStyle(
                  fontSize: 11, fontWeight: FontWeight.w600, color: fg)),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.description_outlined,
              size: 64, color: AppColors.outlineVariant),
          const SizedBox(height: 16),
          Text('Belum ada laporan',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          Text('Semua laporan yang Anda buat akan muncul di sini.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }
}
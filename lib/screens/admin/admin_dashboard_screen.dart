import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../models/laporan_model.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});
  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int _navIndex = 0;
  String _filter = 'Semua';
  final _searchCtrl = TextEditingController();

  final _adminReports = [
    _AdminReport(
      id: '#POL-202310-001',
      time: '12 Menit Lalu',
      title: 'Laporan Pencurian Kendaraan Bermotor',
      desc: 'Kejadian berlangsung di parkiran minimarket Jl. Sudirman pada pukul 14:30 WIB...',
      reporter: 'Budi Santoso',
      location: 'Jakarta Selatan',
      status: 'Baru',
    ),
    _AdminReport(
      id: '#POL-202310-002',
      time: '1 Jam Lalu',
      title: 'Gangguan Ketertiban Lingkungan',
      desc: 'Suara bising dari konstruksi liar di area perumahan melampaui jam operasional...',
      reporter: 'Siti Aminah',
      location: 'Bandung Barat',
      status: 'Proses',
    ),
    _AdminReport(
      id: '#POL-202309-985',
      time: '2 Hari Lalu',
      title: 'Laporan Penipuan Online (Closed)',
      desc: 'Transaksi palsu senilai 5jt rupiah melalui platform media sosial...',
      reporter: 'Rudi Hermawan',
      location: 'Surabaya Pusat',
      status: 'Selesai',
    ),
  ];

  List<_AdminReport> get _filteredReports => _adminReports.where((r) {
    if (_filter == 'Semua') return true;
    return r.status == _filter;
  }).toList();

  @override
  void dispose() { _searchCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface.withOpacity(0.8),
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: CircleAvatar(
            backgroundColor: AppColors.primaryContainer,
            child: const Icon(Icons.admin_panel_settings,
                color: AppColors.onPrimaryContainer, size: 20),
          ),
        ),
        title: const Text('POLISI PENGADUAN',
            style: TextStyle(
                color: AppColors.primary, fontWeight: FontWeight.w800)),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: AppColors.primary),
            onPressed: () => _showNotifBadge(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Dashboard Pemantauan',
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
            Text('Selamat datang kembali, Admin Pusat.',
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: AppColors.onSurfaceVariant)),
            const SizedBox(height: 16),
            _StatsBento(),
            const SizedBox(height: 16),
            _FilterRow(
              activeFilter: _filter,
              searchCtrl: _searchCtrl,
              onFilterChanged: (f) => setState(() => _filter = f),
            ),
            const SizedBox(height: 12),
            ..._filteredReports.map((r) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _AdminReportCard(
                report: r,
                onChangeStatus: () => _showStatusModal(r),
                onDetail: () => context.go('/detail-laporan-admin'),
              ),
            )),
          ],
        ),
      ),
      bottomNavigationBar: _AdminBottomNav(
        currentIndex: _navIndex,
        onTap: (i) {
          if (i == 2) {
            context.go('/admin-profil');
          } else if (i == 1) {
            context.go('/detail-laporan-admin');
          } else {
            setState(() => _navIndex = i);
          }
        },
      ),
    );
  }

  void _showNotifBadge() {
    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tidak ada notifikasi baru.')));
  }

  void _showStatusModal(_AdminReport report) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => _StatusModal(
        currentStatus: report.status,
        onSave: (newStatus) {
          setState(() {
            final idx = _adminReports.indexOf(report);
            _adminReports[idx] = _AdminReport(
              id: report.id, time: report.time,
              title: report.title, desc: report.desc,
              reporter: report.reporter, location: report.location,
              status: newStatus,
            );
          });
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Status diubah ke: $newStatus')));
        },
      ),
    );
  }
}

class _AdminReport {
  final String id, time, title, desc, reporter, location, status;
  const _AdminReport({
    required this.id, required this.time, required this.title,
    required this.desc, required this.reporter, required this.location,
    required this.status,
  });
}

class _StatsBento extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.primaryContainer,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('TOTAL LAPORAN',
                      style: TextStyle(
                          fontSize: 11, letterSpacing: 1,
                          color: AppColors.primaryFixedDim,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  const Text('1,284',
                      style: TextStyle(
                          fontSize: 42, fontWeight: FontWeight.bold,
                          color: AppColors.onPrimary)),
                  Text('+12% Bulan ini',
                      style: TextStyle(
                          fontSize: 12, color: AppColors.primaryFixedDim)),
                ],
              ),
              const Icon(Icons.analytics_outlined,
                  color: AppColors.primaryFixedDim, size: 40),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _StatCard(
              label: 'PERLU VERIFIKASI',
              value: '42',
              sub: 'Tindakan Segera',
              subIcon: Icons.circle,
              subColor: AppColors.error,
              icon: Icons.local_police_outlined,
              iconColor: AppColors.error,
              bg: AppColors.surfaceContainerHigh,
              animate: true,
            )),
            const SizedBox(width: 12),
            Expanded(child: _StatCard(
              label: 'SEDANG DIPROSES',
              value: '156',
              sub: 'Efisiensi: 89%',
              subIcon: null,
              subColor: AppColors.secondary,
              icon: Icons.pending_actions_outlined,
              iconColor: AppColors.onTertiaryContainer,
              bg: AppColors.surfaceContainerLowest,
            )),
          ],
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label, value, sub;
  final IconData icon;
  final Color iconColor, subColor, bg;
  final IconData? subIcon;
  final bool animate;

  const _StatCard({
    required this.label, required this.value, required this.sub,
    required this.icon, required this.iconColor, required this.subColor,
    required this.bg, this.subIcon, this.animate = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(label,
                    style: const TextStyle(
                        fontSize: 10, letterSpacing: 0.5,
                        color: AppColors.onSurfaceVariant,
                        fontWeight: FontWeight.w600)),
              ),
              Icon(icon, color: iconColor, size: 22),
            ],
          ),
          const SizedBox(height: 8),
          Text(value,
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Row(
            children: [
              if (subIcon != null && animate) ...[
                _PulseDot(color: subColor),
                const SizedBox(width: 4),
              ],
              Text(sub, style: TextStyle(fontSize: 11, color: subColor)),
            ],
          ),
        ],
      ),
    );
  }
}

class _PulseDot extends StatefulWidget {
  final Color color;
  const _PulseDot({required this.color});
  @override
  State<_PulseDot> createState() => __PulseDotState();
}

class __PulseDotState extends State<_PulseDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(seconds: 1))..repeat(reverse: true);
    _anim = Tween<double>(begin: 0.3, end: 1.0).animate(_ctrl);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _anim,
    builder: (_, __) => Container(
      width: 8, height: 8,
      decoration: BoxDecoration(
        color: widget.color.withOpacity(_anim.value),
        shape: BoxShape.circle,
      ),
    ),
  );
}

class _FilterRow extends StatelessWidget {
  final String activeFilter;
  final TextEditingController searchCtrl;
  final ValueChanged<String> onFilterChanged;

  const _FilterRow({
    required this.activeFilter,
    required this.searchCtrl,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    final filters = ['Semua', 'Baru', 'Proses', 'Selesai'];
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: filters.map((f) {
              final active = f == activeFilter;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => onFilterChanged(f),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: active
                          ? AppColors.primary
                          : AppColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(999),
                      border: active ? null : Border.all(
                          color: AppColors.outlineVariant),
                    ),
                    child: Text(f,
                        style: TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w500,
                            color: active
                                ? AppColors.onPrimary
                                : AppColors.onSurface)),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: TextField(
            controller: searchCtrl,
            decoration: const InputDecoration(
              hintText: 'Cari ID atau Nama...',
              prefixIcon: Icon(Icons.search, color: AppColors.outline),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ],
    );
  }
}

class _AdminReportCard extends StatelessWidget {
  final _AdminReport report;
  final VoidCallback onChangeStatus;
  final VoidCallback onDetail;

  const _AdminReportCard({
    required this.report,
    required this.onChangeStatus,
    required this.onDetail,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [BoxShadow(
            color: Colors.black.withOpacity(0.03), blurRadius: 4)],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    width: 80, height: 64,
                    color: AppColors.surfaceContainerHigh,
                    child: const Icon(Icons.image_outlined,
                        size: 32, color: AppColors.outlineVariant),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              '${report.id} • ${report.time}',
                              style: const TextStyle(
                                  fontSize: 10, color: AppColors.outline),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          _AdminStatusBadge(status: report.status),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(report.title,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w600),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 2),
                      Text(report.desc,
                          maxLines: 1, overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 12, color: AppColors.onSurfaceVariant)),
                      const SizedBox(height: 6),
                      Row(children: [
                        const Icon(Icons.person_outline,
                            size: 13, color: AppColors.primary),
                        const SizedBox(width: 2),
                        Text(report.reporter,
                            style: const TextStyle(
                                fontSize: 11, color: AppColors.onSurfaceVariant)),
                        const SizedBox(width: 10),
                        const Icon(Icons.location_on_outlined,
                            size: 13, color: AppColors.primary),
                        const SizedBox(width: 2),
                        Text(report.location,
                            style: const TextStyle(
                                fontSize: 11, color: AppColors.onSurfaceVariant)),
                      ]),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (report.status != 'Selesai') ...[
            const Divider(height: 1, color: AppColors.outlineVariant),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: onChangeStatus,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      icon: const Icon(Icons.edit, size: 16),
                      label: const Text('Ubah Status',
                          style: TextStyle(fontSize: 13)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onDetail,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.onSurface,
                        side: const BorderSide(color: AppColors.outline),
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text('Detail',
                          style: TextStyle(fontSize: 13)),
                    ),
                  ),
                ],
              ),
            ),
          ] else ...[
            const Divider(height: 1, color: AppColors.outlineVariant),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.onSurface,
                    side: const BorderSide(color: AppColors.outline),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('Arsip'),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _AdminStatusBadge extends StatelessWidget {
  final String status;
  const _AdminStatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg; Color fg;
    switch (status) {
      case 'Baru':
        bg = AppColors.errorContainer; fg = AppColors.onErrorContainer;
        break;
      case 'Proses':
        bg = AppColors.secondaryContainer; fg = AppColors.onSecondaryContainer;
        break;
      default:
        bg = AppColors.primaryContainer; fg = AppColors.onPrimaryContainer;
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
          color: bg, borderRadius: BorderRadius.circular(4)),
      child: Text(status.toUpperCase(),
          style: TextStyle(
              fontSize: 10, fontWeight: FontWeight.bold, color: fg,
              letterSpacing: 0.3)),
    );
  }
}

class _StatusModal extends StatefulWidget {
  final String currentStatus;
  final ValueChanged<String> onSave;
  const _StatusModal({required this.currentStatus, required this.onSave});
  @override
  State<_StatusModal> createState() => __StatusModalState();
}

class __StatusModalState extends State<_StatusModal> {
  late String _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.currentStatus;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        padding: const EdgeInsets.all(0),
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
                    value: 'Proses',
                    selected: _selected,
                    onTap: () => setState(() => _selected = 'Proses'),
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
              decoration: BoxDecoration(
                  color: iconBg, shape: BoxShape.circle),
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

class _AdminBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const _AdminBottomNav({required this.currentIndex, required this.onTap});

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
              _AdminNavItem(
                  icon: Icons.home_outlined, label: 'Home',
                  active: currentIndex == 0, onTap: () => onTap(0)),
              _AdminNavItem(
                  icon: Icons.description_outlined, label: 'Reports',
                  active: currentIndex == 1, onTap: () => onTap(1)),
              _AdminNavItem(
                  icon: Icons.person_outline, label: 'Profile',
                  active: currentIndex == 2, onTap: () => onTap(2)),
            ],
          ),
        ),
      ),
    );
  }
}

class _AdminNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _AdminNavItem({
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
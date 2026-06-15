import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/bottom_nav_bar.dart';

class DetailLaporanScreen extends StatelessWidget {
  const DetailLaporanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface.withOpacity(0.8),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => context.go('/riwayat'),
        ),
        title: const Text('DETAIL LAPORAN',
            style: TextStyle(
                color: AppColors.primary, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: AppColors.primary),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status & ID
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _StatusPill(),
                const Text('#POL-88291',
                    style: TextStyle(
                        fontSize: 12, color: AppColors.onSurfaceVariant,
                        fontStyle: FontStyle.italic)),
              ],
            ),
            const SizedBox(height: 12),

            // Title
            Text(
              'Pencurian Kendaraan Bermotor di Area Parkir Pasar',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w800,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 20),

            // Evidence + Metadata grid
            _EvidenceGrid(),
            const SizedBox(height: 16),

            // Location card
            _LocationCard(),
            const SizedBox(height: 16),

            // Description
            Text('Deskripsi Kejadian',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
              ),
              child: const Text(
                'Saya memarkirkan motor Honda Vario Hitam (H 1234 AB) di area parkir timur pada jam 14:00. Saat kembali setelah belanja jam 14:30, motor sudah tidak ada di tempat semula. Tukang parkir sedang tidak berada di lokasi saat kejadian. Terdapat CCTV di dekat gerbang keluar pasar.',
                style: TextStyle(
                    fontSize: 15, height: 1.6,
                    color: AppColors.onSurfaceVariant),
              ),
            ),
            const SizedBox(height: 16),

            // Officer response
            _OfficerResponse(),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 1),
    );
  }
}

class _StatusPill extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primaryContainer,
        borderRadius: BorderRadius.circular(999),
        boxShadow: [BoxShadow(
            color: AppColors.primary.withOpacity(0.08),
            blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8, height: 8,
            decoration: BoxDecoration(
              color: AppColors.onPrimaryContainer,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          const Text('SEDANG DIPROSES',
              style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.bold,
                  letterSpacing: 1, color: AppColors.onPrimaryContainer)),
        ],
      ),
    );
  }
}

class _EvidenceGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Main photo
        Expanded(
          flex: 2,
          child: AspectRatio(
            aspectRatio: 4 / 3,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                color: AppColors.surfaceContainerHigh,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    const Icon(Icons.local_parking,
                        size: 64, color: AppColors.outlineVariant),
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.5),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 8, left: 8,
                      child: Row(
                        children: [
                          const Icon(Icons.zoom_in,
                              color: Colors.white, size: 16),
                          const SizedBox(width: 4),
                          const Text('Lihat Foto Lengkap',
                              style: TextStyle(
                                  color: Colors.white, fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),

        // Metadata
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  const Icon(Icons.category_outlined,
                      size: 16, color: AppColors.primary),
                  const SizedBox(width: 4),
                  const Text('Kategori',
                      style: TextStyle(
                          fontSize: 12, fontWeight: FontWeight.bold,
                          color: AppColors.primary)),
                ]),
                const SizedBox(height: 4),
                const Text('Kriminal',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                const Divider(height: 20, color: AppColors.outlineVariant),
                Row(children: [
                  const Icon(Icons.calendar_today,
                      size: 16, color: AppColors.primary),
                  const SizedBox(width: 4),
                  const Text('Tanggal',
                      style: TextStyle(
                          fontSize: 12, fontWeight: FontWeight.bold,
                          color: AppColors.primary)),
                ]),
                const SizedBox(height: 4),
                const Text('24 Okt 2023',
                    style: TextStyle(fontSize: 13)),
                const Text('14:30 WIB',
                    style: TextStyle(
                        fontSize: 12, color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _LocationCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        color: AppColors.surfaceContainerLowest,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.location_on,
                        color: AppColors.primary, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('LOKASI KEJADIAN',
                            style: TextStyle(
                                fontSize: 11, fontWeight: FontWeight.bold,
                                color: AppColors.primary, letterSpacing: 0.5)),
                        const SizedBox(height: 4),
                        Text(
                          'Pasar Kliwon, Jl. Gajah Mada No. 12, Semarang Tengah, Jawa Tengah.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Map area
            Container(
              height: 120,
              color: AppColors.surfaceContainerHigh,
              child: Stack(
                children: [
                  const Center(
                      child: Icon(Icons.map_outlined,
                          size: 48, color: AppColors.outlineVariant)),
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                          color: AppColors.primary, shape: BoxShape.circle),
                      child: const Icon(Icons.my_location,
                          color: Colors.white, size: 20),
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

class _OfficerResponse extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.05),
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
        border: const Border(
            left: BorderSide(color: AppColors.primary, width: 4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44, height: 44,
                decoration: const BoxDecoration(
                    color: AppColors.primary, shape: BoxShape.circle),
                child: const Icon(Icons.policy, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('CATATAN PETUGAS',
                      style: TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w800,
                          color: AppColors.primary, letterSpacing: 0.5)),
                  Text('Inspektur Satu (Iptu) Bambang Hermawan',
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: AppColors.onSurfaceVariant)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.6),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.primary.withOpacity(0.1)),
            ),
            child: const Text(
              '"Laporan telah kami terima dan saat ini tim opsnal sedang melakukan koordinasi dengan pihak pengelola pasar untuk pengecekan rekaman CCTV di titik keluar. Mohon pelapor tetap standby untuk dimintai keterangan lebih lanjut jika diperlukan."',
              style: TextStyle(
                  fontSize: 14, height: 1.6,
                  fontStyle: FontStyle.italic),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Diperbarui pada 24 Okt, 16:00',
                  style: Theme.of(context).textTheme.labelSmall
                      ?.copyWith(color: AppColors.primary.withOpacity(0.6))),
              Row(children: [
                Icon(Icons.verified, size: 13,
                    color: AppColors.primary.withOpacity(0.6)),
                const SizedBox(width: 2),
                Text('Terverifikasi',
                    style: Theme.of(context).textTheme.labelSmall
                        ?.copyWith(color: AppColors.primary.withOpacity(0.6))),
              ]),
            ],
          ),
        ],
      ),
    );
  }
}
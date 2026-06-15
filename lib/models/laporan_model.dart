enum StatusLaporan { menunggu, diproses, selesai, ditolak }

class LaporanModel {
  final String id;
  final String judul;
  final String deskripsi;
  final String tanggal;
  final StatusLaporan status;

  const LaporanModel({
    required this.id,
    required this.judul,
    required this.deskripsi,
    required this.tanggal,
    required this.status,
  });
}

final List<LaporanModel> dummyLaporan = [
  LaporanModel(
    id: '#POL-20231024-001',
    judul: 'Laporan Kerusakan Fasilitas Umum di Taman Kota',
    deskripsi: 'Lampu jalan di area jogging track padam selama 3 malam berturut-turut.',
    tanggal: '24 Oktober 2023',
    status: StatusLaporan.selesai,
  ),
  LaporanModel(
    id: '#POL-20231026-042',
    judul: 'Gangguan Ketertiban Malam Hari',
    deskripsi: 'Suara musik keras dari cafe dekat pemukiman warga melebihi jam operasional.',
    tanggal: '26 Oktober 2023',
    status: StatusLaporan.diproses,
  ),
  LaporanModel(
    id: '#POL-20231027-015',
    judul: 'Laporan Pungutan Liar Parkir',
    deskripsi: 'Terdapat oknum yang meminta biaya parkir tidak resmi di depan ruko pasar lama.',
    tanggal: '27 Oktober 2023',
    status: StatusLaporan.menunggu,
  ),
  LaporanModel(
    id: '#POL-20231021-088',
    judul: 'Laporan Kehilangan Barang Berharga',
    deskripsi: 'Mohon maaf, laporan Anda ditolak karena informasi lokasi kejadian tidak spesifik.',
    tanggal: '21 Oktober 2023',
    status: StatusLaporan.ditolak,
  ),
];
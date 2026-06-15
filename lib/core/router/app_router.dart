import 'package:go_router/go_router.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/auth/login_screen.dart';
import '../../screens/auth/register_screen.dart';
import '../../screens/masyarakat/dashboard_screen.dart';
import '../../screens/masyarakat/buat_laporan_screen.dart';
import '../../screens/masyarakat/riwayat_screen.dart';
import '../../screens/masyarakat/detail_laporan_screen.dart';
import '../../screens/masyarakat/profil_screen.dart' show ProfilScreen;
import '../../screens/admin/admin_dashboard_screen.dart';
import '../../screens/admin/admin_profil_screen.dart' show AdminProfilScreen;
import '../../screens/admin/admin_detail_laporan_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (c, s) => const SplashScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (c, s) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      builder: (c, s) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/dashboard',
      builder: (c, s) => const DashboardScreen(),
    ),
    GoRoute(
      path: '/buat-laporan',
      builder: (c, s) => const BuatLaporanScreen(),
    ),
    GoRoute(
      path: '/riwayat',
      builder: (c, s) => const RiwayatScreen(),
    ),
    GoRoute(
      path: '/detail-laporan',
      builder: (c, s) => const DetailLaporanScreen(),
    ),
    GoRoute(
      path: '/profil',
      builder: (c, s) => const ProfilScreen(),
    ),
    GoRoute(
      path: '/admin',
      builder: (c, s) => const AdminDashboardScreen(),
    ),
    GoRoute(
      path: '/admin-profil',
      builder: (c, s) => const AdminProfilScreen(),
    ),
    GoRoute(
      path: '/detail-laporan-admin',
      builder: (c, s) => const AdminDetailLaporanScreen(),
    ),
  ],
);
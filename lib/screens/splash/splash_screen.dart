import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _textController;
  late AnimationController _progressController;

  late Animation<double> _logoFade;
  late Animation<Offset> _logoSlide;
  late Animation<double> _textFade;
  late Animation<Offset> _textSlide;
  late Animation<double> _progress;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));
    _textController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));
    _progressController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2500));

    _logoFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _logoController, curve: Curves.easeOut));
    _logoSlide = Tween<Offset>(
        begin: const Offset(0, 0.3), end: Offset.zero).animate(
        CurvedAnimation(parent: _logoController, curve: Curves.easeOutCubic));

    _textFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _textController, curve: Curves.easeOut));
    _textSlide = Tween<Offset>(
        begin: const Offset(0, 0.3), end: Offset.zero).animate(
        CurvedAnimation(parent: _textController, curve: Curves.easeOutCubic));

    _progress = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _progressController, curve: Curves.easeInOut));

    // Sequence animations
    Future.delayed(const Duration(milliseconds: 200), () {
      _logoController.forward();
    });
    Future.delayed(const Duration(milliseconds: 400), () {
      _textController.forward();
    });
    Future.delayed(const Duration(milliseconds: 800), () {
      _progressController.forward();
    });

    // Navigate after splash
    Future.delayed(const Duration(milliseconds: 3500), () {
      if (mounted) context.go('/login');
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceBright,
      body: Stack(
        children: [
          // Background decorative blobs
          Positioned(
            top: 0, left: 0,
            child: Container(
              width: 120, height: 120,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.05),
                borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(999)),
              ),
            ),
          ),
          Positioned(
            bottom: 0, right: 0,
            child: Container(
              width: 180, height: 180,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.05),
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(999)),
              ),
            ),
          ),

          // Main content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo
                FadeTransition(
                  opacity: _logoFade,
                  child: SlideTransition(
                    position: _logoSlide,
                    child: Container(
                      width: 180, height: 180,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLowest,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                              color: AppColors.primary.withOpacity(0.15),
                              blurRadius: 48, offset: const Offset(0, 12)),
                        ],
                        border: Border.all(
                            color: AppColors.outlineVariant.withOpacity(0.3)),
                      ),
                      child: ClipOval(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Image.asset(
                            'assets/images/logo_kepolisian.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // Title
                FadeTransition(
                  opacity: _textFade,
                  child: SlideTransition(
                    position: _textSlide,
                    child: Column(
                      children: [
                        Text(
                          'PENGADUAN MASYARAKAT',
                          style: Theme.of(context)
                              .textTheme.headlineSmall?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'MELAYANI DAN MELINDUNGI',
                          style: Theme.of(context)
                              .textTheme.labelLarge?.copyWith(
                            color: AppColors.secondaryFixedDim,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 48),

                // Progress bar
                FadeTransition(
                  opacity: _textFade,
                  child: SizedBox(
                    width: 192,
                    child: AnimatedBuilder(
                      animation: _progress,
                      builder: (_, __) => ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: _progress.value,
                          backgroundColor: AppColors.surfaceContainerHigh,
                          valueColor: const AlwaysStoppedAnimation(
                              AppColors.primaryContainer),
                          minHeight: 4,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bottom badge
          Positioned(
            bottom: 32, left: 0, right: 0,
            child: FadeTransition(
              opacity: _textFade,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.verified_user,
                          size: 16, color: AppColors.primary),
                      const SizedBox(width: 4),
                      Text('SISTEM RESMI KEPOLISIAN',
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                            color: AppColors.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1,
                          )),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text('Versi 2.4.0',
                      style: Theme.of(context).textTheme.labelSmall
                          ?.copyWith(color: AppColors.outline)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
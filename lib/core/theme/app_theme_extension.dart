import 'package:flutter/material.dart';
import 'app_colors.dart';

extension AppThemeExtension on BuildContext {
  _AppAdaptiveColors get appColors => _AppAdaptiveColors(this);
}

class _AppAdaptiveColors {
  final BuildContext _ctx;
  const _AppAdaptiveColors(this._ctx);

  // Karena app_colors.dart sudah full dark,
  // semua getter langsung return AppColors konstanta
  Color get surface                => AppColors.surface;
  Color get surfaceBright          => AppColors.surfaceBright;
  Color get surfaceDim             => AppColors.surfaceDim;
  Color get surfaceVariant         => AppColors.surfaceVariant;
  Color get surfaceContainer       => AppColors.surfaceContainer;
  Color get surfaceContainerLow    => AppColors.surfaceContainerLow;
  Color get surfaceContainerLowest => AppColors.surfaceContainerLowest;
  Color get surfaceContainerHigh   => AppColors.surfaceContainerHigh;
  Color get surfaceContainerHighest=> AppColors.surfaceContainerHighest;
  Color get inverseSurface         => AppColors.inverseSurface;
  Color get inverseOnSurface       => AppColors.inverseOnSurface;
  Color get onSurface              => AppColors.onSurface;
  Color get onSurfaceVariant       => AppColors.onSurfaceVariant;
  Color get background             => AppColors.background;
  Color get onBackground           => AppColors.onBackground;
  Color get primary                => AppColors.primary;
  Color get primaryContainer       => AppColors.primaryContainer;
  Color get primaryFixed           => AppColors.primaryFixed;
  Color get onPrimary              => AppColors.onPrimary;
  Color get onPrimaryContainer     => AppColors.onPrimaryContainer;
  Color get inversePrimary         => AppColors.inversePrimary;
  Color get secondary              => AppColors.secondary;
  Color get secondaryContainer     => AppColors.secondaryContainer;
  Color get onSecondary            => AppColors.onSecondary;
  Color get onSecondaryContainer   => AppColors.onSecondaryContainer;
  Color get tertiary               => AppColors.tertiary;
  Color get tertiaryContainer      => AppColors.tertiaryContainer;
  Color get onTertiary             => AppColors.onTertiary;
  Color get onTertiaryContainer    => AppColors.onTertiaryContainer;
  Color get error                  => AppColors.error;
  Color get errorContainer         => AppColors.errorContainer;
  Color get onError                => AppColors.onError;
  Color get onErrorContainer       => AppColors.onErrorContainer;
  Color get outline                => AppColors.outline;
  Color get outlineVariant         => AppColors.outlineVariant;
  Color get surfaceTint            => AppColors.surfaceTint;
}
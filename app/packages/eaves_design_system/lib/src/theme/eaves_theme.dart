import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/theme/eaves_tokens.dart';
import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_motion.dart';
import 'package:eaves_design_system/src/tokens/eaves_radius.dart';
import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Tema do Eaves.
///
/// Configura também o `ThemeData` do Material para que widgets nativos
/// (seletor de data, menus, barra de navegação) herdem o padrão.
final class EavesTheme {
  const EavesTheme._();

  /// Tema claro.
  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: EavesColors.primaryMin,
      primary: EavesColors.primaryMax,
      onPrimary: EavesColors.onColor,
      secondary: EavesColors.secondaryMax,
      onSecondary: EavesColors.onColor,
      error: EavesColors.error,
      surface: EavesColors.surface,
      onSurface: EavesColors.ink,
    );

    final textTheme = TextTheme(
      displaySmall: EavesTextVariant.display.style,
      headlineSmall: EavesTextVariant.headline.style,
      titleLarge: EavesTextVariant.title.style,
      titleMedium: EavesTextVariant.subtitle.style,
      titleSmall: EavesTextVariant.label.style,
      bodyLarge: EavesTextVariant.bodyLarge.style,
      bodyMedium: EavesTextVariant.body.style,
      bodySmall: EavesTextVariant.caption.style,
      labelLarge: EavesTextVariant.label.style,
      labelMedium: EavesTextVariant.label.style,
      labelSmall: EavesTextVariant.labelSmall.style,
    ).apply(bodyColor: EavesColors.ink, displayColor: EavesColors.inkStrong);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      textTheme: textTheme,
      fontFamily: EavesFont.secondary.family,
      fontFamilyFallback: const <String>['Roboto'],
      scaffoldBackgroundColor: EavesColors.surface,
      extensions: const <ThemeExtension<dynamic>>[EavesTokens.light],
      splashFactory: NoSplash.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: EavesColors.surface,
        surfaceTintColor: EavesColors.transparent,
        foregroundColor: EavesColors.inkStrong,
        elevation: 0,
        scrolledUnderElevation: 1,
        centerTitle: false,
        titleTextStyle: EavesTextVariant.subtitle.style.copyWith(color: EavesColors.inkStrong, fontSize: 18),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: EavesColors.surface,
        indicatorColor: EavesColors.infoSoft,
        surfaceTintColor: EavesColors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => EavesTextVariant.labelSmall.style.copyWith(
            color: states.contains(WidgetState.selected) ? EavesColors.primaryMax : EavesColors.muted,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) =>
              IconThemeData(color: states.contains(WidgetState.selected) ? EavesColors.primaryMax : EavesColors.muted),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: EavesColors.surface,
        surfaceTintColor: EavesColors.transparent,
        showDragHandle: true,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(EavesRadius.xl))),
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: EavesColors.surface,
        surfaceTintColor: EavesColors.transparent,
        headerBackgroundColor: EavesColors.primaryMax,
        headerForegroundColor: EavesColors.onColor,
        shape: RoundedRectangleBorder(borderRadius: EavesRadius.all(EavesRadius.xl)),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: EavesColors.accentBlue),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: EavesColors.primaryMax,
        selectionHandleColor: EavesColors.primaryMax,
      ),
      dividerTheme: const DividerThemeData(color: EavesColors.border, space: EavesSpacing.lg),
    );
  }

  /// Duração padrão das transições de tela.
  static const Duration pageTransition = EavesMotion.page;
}

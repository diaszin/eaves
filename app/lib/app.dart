import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations, MaterialApp, ThemeMode;

import 'package:eaves/core/router/app_router.dart';

/// Raiz do app: tema do design system, pt-BR e rotas.
class EavesApp extends ConsumerWidget {
  /// Cria o app.
  const EavesApp({super.key});

  /// Idioma único do app.
  static const Locale locale = Locale('pt', 'BR');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Eaves',
      debugShowCheckedModeBanner: false,
      theme: EavesTheme.light(),
      themeMode: ThemeMode.light,
      locale: locale,
      supportedLocales: const <Locale>[locale],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}

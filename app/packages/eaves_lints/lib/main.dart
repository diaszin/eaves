import 'package:analysis_server_plugin/plugin.dart';
import 'package:analysis_server_plugin/registry.dart';

import 'package:eaves_lints/src/rules/avoid_magic_spacing.dart';
import 'package:eaves_lints/src/rules/avoid_material_primitives.dart';
import 'package:eaves_lints/src/rules/avoid_raw_colors.dart';
import 'package:eaves_lints/src/rules/avoid_raw_text_style.dart';
import 'package:eaves_lints/src/rules/layer_boundaries.dart';

/// Ponto de entrada carregado pelo Dart Analysis Server.
final plugin = EavesLintsPlugin();

/// Plugin com as regras que engessam o design system e a arquitetura.
class EavesLintsPlugin extends Plugin {
  @override
  String get name => 'eaves_lints';

  @override
  void register(PluginRegistry registry) {
    // Registradas como "warning rules": ficam ativas por padrão, sem opt-in.
    registry
      ..registerWarningRule(AvoidRawColors())
      ..registerWarningRule(AvoidRawTextStyle())
      ..registerWarningRule(AvoidMaterialPrimitives())
      ..registerWarningRule(AvoidMagicSpacing())
      ..registerWarningRule(LayerBoundaries());
  }
}

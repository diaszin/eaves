/// Classificação de arquivos do app Eaves por camada, usada pelas regras.
library;

/// Camadas da arquitetura limpa.
enum EavesLayer {
  /// Regras de negócio puras.
  domain,

  /// Acesso a dados.
  data,

  /// Interface.
  presentation,

  /// Fora de uma feature (core, main, app).
  other,
}

/// Informações de um arquivo do app relevantes para as regras.
final class EavesFileInfo {
  /// Cria as informações a partir de um caminho absoluto.
  factory EavesFileInfo.fromPath(String rawPath) {
    final path = rawPath.replaceAll(r'\', '/');
    final generated = path.endsWith('.g.dart') || path.endsWith('.freezed.dart');
    final inDesignSystem = path.contains('/packages/eaves_design_system/');
    final inLints = path.contains('/packages/eaves_lints/');
    final libIndex = path.lastIndexOf('/lib/');
    final inAppLib = libIndex >= 0 && !inDesignSystem && !inLints && !path.contains('/widgetbook/');
    final relative = libIndex >= 0 ? path.substring(libIndex + 5) : path;

    String? feature;
    var layer = EavesLayer.other;
    var isProvider = false;
    final match = RegExp(r'^features/([a-z0-9_]+)/(domain|data|presentation)/').firstMatch(relative);
    if (match != null) {
      feature = match.group(1);
      layer = EavesLayer.values.byName(match.group(2)!);
      isProvider = relative.startsWith('features/$feature/presentation/providers/');
    }

    return EavesFileInfo._(
      relativePath: relative,
      isGenerated: generated,
      isAppSource: inAppLib && !generated,
      feature: feature,
      layer: layer,
      isPresentationProvider: isProvider,
    );
  }

  const EavesFileInfo._({
    required this.relativePath,
    required this.isGenerated,
    required this.isAppSource,
    required this.feature,
    required this.layer,
    required this.isPresentationProvider,
  });

  /// Caminho relativo a `lib/`.
  final String relativePath;

  /// Se é código gerado.
  final bool isGenerated;

  /// Se é código-fonte do app (fora do design system, do Widgetbook e de gerados).
  final bool isAppSource;

  /// Nome da feature, se o arquivo estiver em `features/<nome>/`.
  final String? feature;

  /// Camada.
  final EavesLayer layer;

  /// Se está em `presentation/providers/` (composição de dependências).
  final bool isPresentationProvider;
}

/// Destino de um import `package:eaves/features/...`.
final class EavesImportTarget {
  const EavesImportTarget._(this.feature, this.layer, {required this.isProvider});

  /// Interpreta [uri]; retorna `null` se não apontar para uma feature do app.
  static EavesImportTarget? parse(String uri) {
    final match = RegExp(r'^package:eaves/features/([a-z0-9_]+)/(domain|data|presentation)/').firstMatch(uri);
    if (match == null) return null;
    final feature = match.group(1)!;
    return EavesImportTarget._(
      feature,
      EavesLayer.values.byName(match.group(2)!),
      isProvider: uri.startsWith('package:eaves/features/$feature/presentation/providers/'),
    );
  }

  /// Feature de destino.
  final String feature;

  /// Camada de destino.
  final EavesLayer layer;

  /// Se aponta para `presentation/providers/` (API pública de estado da feature).
  final bool isProvider;
}

/// Motivo pelo qual um import viola as fronteiras de camada, ou `null`.
String? layerViolation(EavesFileInfo file, String uri) {
  if (file.feature == null) return null;

  if (file.layer == EavesLayer.domain) {
    const forbidden = <String>[
      'package:flutter/',
      'package:material_ui/',
      'package:cupertino_ui/',
      'package:dio/',
      'package:flutter_riverpod/',
      'package:riverpod/',
      'package:riverpod_annotation/',
      'package:go_router/',
      'package:eaves_design_system/',
      'package:flutter_secure_storage/',
      'dart:ui',
      'dart:io',
      'dart:html',
    ];
    for (final prefix in forbidden) {
      if (uri.startsWith(prefix)) return 'o domínio deve ser Dart puro (importou "$uri")';
    }
  }

  final target = EavesImportTarget.parse(uri);
  if (target == null) return null;

  if (file.layer == EavesLayer.domain && target.layer != EavesLayer.domain) {
    return 'o domínio não pode depender de ${target.layer.name}';
  }

  if (target.feature != file.feature) {
    final isPublicApi =
        target.layer == EavesLayer.domain || (target.isProvider && file.layer == EavesLayer.presentation);
    if (!isPublicApi) {
      return 'de outra feature só se usa o domínio ou presentation/providers/ '
          '(${file.feature} → ${target.feature}/${target.layer.name})';
    }
  }

  if (target.feature == file.feature) {
    if (file.layer == EavesLayer.data && target.layer == EavesLayer.presentation) {
      return 'a camada de dados não pode depender da apresentação';
    }
    if (file.layer == EavesLayer.presentation && target.layer == EavesLayer.data && !file.isPresentationProvider) {
      return 'telas e widgets não podem importar a camada de dados; '
          'injete dependências em presentation/providers/';
    }
  }

  return null;
}

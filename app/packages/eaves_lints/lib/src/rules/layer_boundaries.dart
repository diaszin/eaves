import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/error/error.dart';

import 'package:eaves_lints/src/eaves_paths.dart';
import 'package:eaves_lints/src/rules/eaves_rule_base.dart';

/// Garante a regra de dependência da arquitetura limpa.
///
/// - `domain` é Dart puro e não depende de `data` nem de `presentation`;
/// - `data` não depende de `presentation`;
/// - telas e widgets não importam `data` (só `presentation/providers/`);
/// - uma feature só depende do `domain` de outra.
class LayerBoundaries extends AnalysisRule {
  /// Cria a regra.
  LayerBoundaries() : super(name: 'layer_boundaries', description: _description);

  static const String _description = 'Respeite a regra de dependência entre camadas e features.';

  /// Código do diagnóstico.
  static const LintCode code = LintCode(
    'layer_boundaries',
    'Import viola a arquitetura limpa: {0}.',
    correctionMessage: 'Dependa de contratos do domínio e injete implementações via providers.',
    severity: DiagnosticSeverity.ERROR,
  );

  @override
  DiagnosticCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(RuleVisitorRegistry registry, RuleContext context) {
    registry.addImportDirective(this, _Visitor(this, context));
  }
}

class _Visitor extends EavesVisitor {
  _Visitor(super.rule, super.context);

  @override
  void visitImportDirective(ImportDirective node) {
    final info = file;
    if (!info.isAppSource) return;
    final uri = node.uri.stringValue;
    if (uri == null) return;
    final reason = layerViolation(info, uri);
    if (reason != null) rule.reportAtNode(node.uri, arguments: <Object>[reason]);
  }
}

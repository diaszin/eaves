import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/error/error.dart';

import 'package:eaves_lints/src/rules/eaves_rule_base.dart';

/// Proíbe estilos de texto avulsos fora do design system.
class AvoidRawTextStyle extends AnalysisRule {
  /// Cria a regra.
  AvoidRawTextStyle() : super(name: 'avoid_raw_text_style', description: _description);

  static const String _description = 'Tipografia deve vir de EavesTextVariant.';

  /// Código do diagnóstico.
  static const LintCode code = LintCode(
    'avoid_raw_text_style',
    'Estilo de texto fora da escala tipográfica do Eaves.',
    correctionMessage: 'Use EavesText com uma EavesTextVariant.',
    severity: DiagnosticSeverity.ERROR,
  );

  @override
  DiagnosticCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(RuleVisitorRegistry registry, RuleContext context) {
    final visitor = _Visitor(this, context);
    registry
      ..addInstanceCreationExpression(this, visitor)
      ..addSimpleIdentifier(this, visitor);
  }
}

class _Visitor extends EavesVisitor {
  _Visitor(super.rule, super.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (!file.isAppSource) return;
    if (EavesVisitor.constructedType(node) == 'TextStyle') rule.reportAtNode(node);
  }

  @override
  void visitSimpleIdentifier(SimpleIdentifier node) {
    if (!file.isAppSource) return;
    if (node.name == 'GoogleFonts') rule.reportAtNode(node);
  }
}

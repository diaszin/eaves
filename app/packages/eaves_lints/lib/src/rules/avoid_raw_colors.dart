import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/error/error.dart';

import 'package:eaves_lints/src/rules/eaves_rule_base.dart';

/// Proíbe cores literais fora do design system.
class AvoidRawColors extends AnalysisRule {
  /// Cria a regra.
  AvoidRawColors() : super(name: 'avoid_raw_colors', description: _description);

  static const String _description = 'Cores devem vir de EavesColors / EavesTextTone.';

  /// Código do diagnóstico.
  static const LintCode code = LintCode(
    'avoid_raw_colors',
    'Cor literal fora do design system.',
    correctionMessage: 'Use EavesColors.* ou um tom do componente (EavesTextTone, variantes).',
    severity: DiagnosticSeverity.ERROR,
  );

  @override
  DiagnosticCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(RuleVisitorRegistry registry, RuleContext context) {
    final visitor = _Visitor(this, context);
    registry
      ..addInstanceCreationExpression(this, visitor)
      ..addPrefixedIdentifier(this, visitor);
  }
}

class _Visitor extends EavesVisitor {
  _Visitor(super.rule, super.context);

  static const Set<String> _colorTypes = <String>{'Color', 'MaterialColor', 'ColorSwatch'};
  static const Set<String> _paletteClasses = <String>{'Colors', 'CupertinoColors'};

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (!file.isAppSource) return;
    if (_colorTypes.contains(EavesVisitor.constructedType(node))) rule.reportAtNode(node);
  }

  @override
  void visitPrefixedIdentifier(PrefixedIdentifier node) {
    if (!file.isAppSource) return;
    if (_paletteClasses.contains(node.prefix.name)) rule.reportAtNode(node);
  }
}

import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/error/error.dart';

import 'package:eaves_lints/src/rules/eaves_rule_base.dart';

/// Proíbe espaçamentos com números literais fora do design system.
class AvoidMagicSpacing extends AnalysisRule {
  /// Cria a regra.
  AvoidMagicSpacing() : super(name: 'avoid_magic_spacing', description: _description);

  static const String _description = 'Espaçamentos devem vir de EavesSpacing / EavesGap.';

  /// Código do diagnóstico.
  static const LintCode code = LintCode(
    'avoid_magic_spacing',
    'Espaçamento com número literal.',
    correctionMessage: 'Use EavesSpacing.* em EdgeInsets ou EavesGap.*.',
    severity: DiagnosticSeverity.ERROR,
  );

  @override
  DiagnosticCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(RuleVisitorRegistry registry, RuleContext context) {
    registry.addInstanceCreationExpression(this, _Visitor(this, context));
  }
}

class _Visitor extends EavesVisitor {
  _Visitor(super.rule, super.context);

  static const Set<String> _spacingTypes = <String>{'EdgeInsets', 'EdgeInsetsDirectional', 'SizedBox'};

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (!file.isAppSource) return;
    if (!_spacingTypes.contains(EavesVisitor.constructedType(node))) return;

    for (final argument in node.argumentList.arguments) {
      final value = argument.argumentExpression;
      if (_isNonZeroLiteral(value)) {
        rule.reportAtNode(value);
      }
    }
  }

  static bool _isNonZeroLiteral(Expression expression) {
    var current = expression;
    if (current is PrefixExpression) current = current.operand;
    if (current is IntegerLiteral) return (current.value ?? 0) != 0;
    if (current is DoubleLiteral) return current.value != 0;
    return false;
  }
}

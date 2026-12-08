import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/error/error.dart';

import 'package:eaves_lints/src/rules/eaves_rule_base.dart';

/// Proíbe widgets visuais do Material/Cupertino quando existe um equivalente
/// no design system.
class AvoidMaterialPrimitives extends AnalysisRule {
  /// Cria a regra.
  AvoidMaterialPrimitives() : super(name: 'avoid_material_primitives', description: _description);

  static const String _description = 'Use os componentes Eaves* no lugar dos widgets do Material.';

  /// Código do diagnóstico.
  static const LintCode code = LintCode(
    'avoid_material_primitives',
    "'{0}' não pode ser usado fora do design system.",
    correctionMessage: 'Use {1}.',
    severity: DiagnosticSeverity.ERROR,
  );

  /// Widget proibido → substituto no design system.
  static const Map<String, String> replacements = <String, String>{
    'Text': 'EavesText',
    'RichText': 'EavesText',
    'Icon': 'EavesIcon',
    'Scaffold': 'EavesScaffold',
    'AppBar': 'EavesAppBar',
    'NavigationBar': 'EavesNavigationBar',
    'BottomNavigationBar': 'EavesNavigationBar',
    'ElevatedButton': 'EavesButton',
    'FilledButton': 'EavesButton',
    'TextButton': 'EavesButton ou EavesLink',
    'OutlinedButton': 'EavesButton',
    'IconButton': 'EavesIconButton',
    'FloatingActionButton': 'EavesButton',
    'InkWell': 'EavesPressable',
    'GestureDetector': 'EavesPressable',
    'TextField': 'EavesTextField',
    'TextFormField': 'EavesTextField',
    'DropdownButton': 'EavesDropdown',
    'DropdownButtonFormField': 'EavesDropdown',
    'Card': 'EavesCard',
    'Chip': 'EavesChip',
    'ChoiceChip': 'EavesChip.choice',
    'FilterChip': 'EavesChip.choice',
    'ActionChip': 'EavesChip',
    'InputChip': 'EavesChip',
    'ListTile': 'EavesListTile',
    'CircularProgressIndicator': 'EavesLoading',
    'LinearProgressIndicator': 'EavesStepper ou EavesLoading',
    'AlertDialog': 'EavesBottomSheet',
    'SimpleDialog': 'EavesBottomSheet',
    'SnackBar': 'EavesBottomSheet',
    'CupertinoButton': 'EavesButton',
  };

  /// Funções proibidas → substituto.
  static const Map<String, String> functionReplacements = <String, String>{
    'showModalBottomSheet': 'EavesBottomSheet.show',
    'showBottomSheet': 'EavesBottomSheet.show',
    'showDialog': 'EavesBottomSheet.show',
    'showDatePicker': 'EavesDateField',
    'showCupertinoModalPopup': 'EavesBottomSheet.show',
  };

  @override
  DiagnosticCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(RuleVisitorRegistry registry, RuleContext context) {
    final visitor = _Visitor(this, context);
    registry
      ..addInstanceCreationExpression(this, visitor)
      ..addMethodInvocation(this, visitor);
  }
}

class _Visitor extends EavesVisitor {
  _Visitor(super.rule, super.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (!file.isAppSource) return;
    final type = EavesVisitor.constructedType(node);
    final replacement = AvoidMaterialPrimitives.replacements[type];
    if (type != null && replacement != null) {
      rule.reportAtNode(node.constructorName, arguments: <Object>[type, replacement]);
    }
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    if (!file.isAppSource || node.target != null) return;
    final name = node.methodName.name;
    final replacement = AvoidMaterialPrimitives.functionReplacements[name];
    if (replacement != null) {
      rule.reportAtNode(node.methodName, arguments: <Object>[name, replacement]);
    }
  }
}

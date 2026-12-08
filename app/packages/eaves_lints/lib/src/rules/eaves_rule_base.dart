import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';

import 'package:eaves_lints/src/eaves_paths.dart';

/// Visitor base que só atua em código-fonte do app (fora do design system).
abstract class EavesVisitor extends SimpleAstVisitor<void> {
  /// Cria o visitor.
  EavesVisitor(this.rule, this.context);

  /// Regra que reporta.
  final AnalysisRule rule;

  /// Contexto da análise.
  final RuleContext context;

  /// Informações do arquivo atual.
  EavesFileInfo get file => EavesFileInfo.fromPath((context.currentUnit ?? context.definingUnit).file.path);

  /// Nome da classe construída por [node].
  static String? constructedType(InstanceCreationExpression node) => node.constructorName.type.element?.name;
}

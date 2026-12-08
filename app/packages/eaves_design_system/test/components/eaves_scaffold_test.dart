import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> pump(WidgetTester tester, Widget child) =>
      tester.pumpWidget(MaterialApp(theme: EavesTheme.light(), home: child));

  testWidgets('rolável e centralizado faz layout sem erro', (tester) async {
    await pump(tester, const EavesScaffold(centerContent: true, body: Column(children: <Widget>[EavesText('Olá')])));
    expect(tester.takeException(), isNull);
    expect(find.text('Olá'), findsOneWidget);
  });

  testWidgets('rolável com título e rodapé faz layout sem erro', (tester) async {
    await pump(
      tester,
      const EavesScaffold(
        title: 'Título',
        bottom: EavesButton(label: 'Confirmar', onPressed: null),
        body: Column(children: <Widget>[EavesText('Corpo')]),
      ),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('não rolável aceita lista que ocupa a altura', (tester) async {
    await pump(tester, EavesScaffold(scrollable: false, body: ListView(children: const <Widget>[EavesText('Item')])));
    expect(tester.takeException(), isNull);
  });
}

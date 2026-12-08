import 'package:eaves/core/di/core_providers.dart';
import 'package:eaves/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/memory_key_value_store.dart';

void main() {
  Future<void> pumpSignIn(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [keyValueStoreProvider.overrideWithValue(MemoryKeyValueStore())],
        child: MaterialApp(theme: EavesTheme.light(), home: const SignInScreen()),
      ),
    );
    await tester.pump();
  }

  testWidgets('mostra erros de validação ao entrar sem preencher', (tester) async {
    await pumpSignIn(tester);
    await tester.tap(find.text('Entrar'));
    await tester.pump();

    expect(find.text('O e-mail é obrigatório'), findsOneWidget);
    expect(find.text('A senha é obrigatória'), findsOneWidget);
  });

  testWidgets('valida formato de e-mail e tamanho da senha', (tester) async {
    await pumpSignIn(tester);
    final fields = find.byType(EditableText);
    await tester.enterText(fields.at(0), 'maria@');
    await tester.enterText(fields.at(1), '123');
    await tester.tap(find.text('Entrar'));
    await tester.pump();

    expect(find.text('Informe um e-mail válido'), findsOneWidget);
    expect(find.text('A senha deve ter no mínimo 8 caracteres'), findsOneWidget);
  });
}

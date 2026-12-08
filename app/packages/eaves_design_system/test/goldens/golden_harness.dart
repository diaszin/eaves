import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/eaves_design_system.dart';

/// Renderiza [child] com o tema do Eaves em uma superfície de [size].
Future<void> pumpGolden(WidgetTester tester, Widget child, {Size size = const Size(400, 600)}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: EavesTheme.light(),
      home: Scaffold(
        backgroundColor: EavesColors.secondaryMin,
        body: Padding(padding: const EdgeInsets.all(EavesSpacing.lg), child: child),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 600));
}

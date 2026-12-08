@Tags(<String>['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/eaves_design_system.dart';

import 'golden_harness.dart';

void main() {
  testWidgets('botões', (tester) async {
    await pumpGolden(
      tester,
      Column(
        spacing: EavesSpacing.sm,
        children: <Widget>[
          for (final variant in EavesButtonVariant.values)
            EavesButton(label: variant.name, onPressed: () {}, variant: variant),
          const EavesButton(label: 'desabilitado', onPressed: null),
          EavesButton(label: 'carregando', onPressed: () {}, loading: true),
          EavesButton.microsoft(onPressed: () {}),
        ],
      ),
      size: const Size(400, 720),
    );
    await expectLater(find.byType(Column).first, matchesGoldenFile('eaves_button.png'));
  });

  testWidgets('etiquetas e opções', (tester) async {
    await pumpGolden(
      tester,
      Wrap(
        spacing: EavesSpacing.sm,
        runSpacing: EavesSpacing.sm,
        children: <Widget>[
          for (final tone in EavesChipTone.values) EavesChip.tag(label: tone.name, tone: tone),
          const EavesChip.tag(label: '1 min', tone: EavesChipTone.neutral, icon: Icons.timelapse),
          EavesChip.choice(label: 'FELIZ', selected: true, onPressed: () {}),
          EavesChip.choice(label: 'TRISTE', selected: false, onPressed: () {}),
          EavesSlotTile(title: '08:00 a 09:00', selected: true, onPressed: () {}),
          EavesDateTile(weekday: 'Seg', date: '08/12', selected: true, onPressed: () {}),
          EavesDateTile(weekday: 'Ter', date: '09/12', selected: false, onPressed: () {}),
        ],
      ),
    );
    await expectLater(find.byType(Wrap), matchesGoldenFile('eaves_chip.png'));
  });

  testWidgets('campos', (tester) async {
    await pumpGolden(
      tester,
      Form(
        child: Column(
          spacing: EavesSpacing.md,
          children: <Widget>[
            const EavesTextField(label: 'E-mail', hint: 'seuemail@exemplo.com', leadingIcon: Icons.email_outlined),
            const EavesPasswordField(label: 'Senha'),
            const EavesMaskedField(label: 'CPF', mask: EavesMask.cpf, hint: '123.456.789-00'),
            EavesDropdown<String>(
              label: 'Raça',
              value: 'preta',
              onChanged: (_) {},
              items: const <EavesDropdownItem<String>>[EavesDropdownItem<String>(value: 'preta', label: 'Preta')],
            ),
            const EavesTextField(label: 'Desabilitado', initialValue: 'aluno@ufba.br', enabled: false),
          ],
        ),
      ),
    );
    await expectLater(find.byType(Form), matchesGoldenFile('eaves_text_field.png'));
  });

  testWidgets('cards, itens de menu e avatares', (tester) async {
    await pumpGolden(
      tester,
      Column(
        spacing: EavesSpacing.md,
        children: <Widget>[
          const EavesCard.banner(
            seed: 7,
            child: Row(
              children: <Widget>[
                EavesAvatar.initials(name: 'Maria Souza', seed: 7),
                EavesGap.md(),
                EavesText('Maria Souza', variant: EavesTextVariant.subtitle),
              ],
            ),
          ),
          EavesListTile(
            icon: Icons.perm_identity,
            title: 'Dados pessoais',
            subtitle: 'Nome, telefone e documento',
            onPressed: () {},
          ),
          const EavesCard(variant: EavesCardVariant.highlighted, child: EavesText.title('Como você está hoje?')),
          const EavesStepper(current: 2, total: 3, labels: <String>['Pessoal', 'Contato', 'Acesso']),
        ],
      ),
      size: const Size(400, 640),
    );
    await expectLater(find.byType(Column).first, matchesGoldenFile('eaves_card.png'));
  });

  testWidgets('sheet de erro', (tester) async {
    await pumpGolden(tester, const EavesErrorSheet(message: 'E-mail ou senha inválidos'));
    await expectLater(find.byType(EavesErrorSheet), matchesGoldenFile('eaves_error_sheet.png'));
  });
}

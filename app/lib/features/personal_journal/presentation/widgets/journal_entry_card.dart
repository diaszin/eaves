import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';

import 'package:eaves/core/utils/date_formats.dart';
import 'package:eaves/features/personal_journal/domain/entities/journal_entry.dart';

/// Item da lista do diário: data e emoção.
class JournalEntryCard extends StatelessWidget {
  /// Cria o card.
  const JournalEntryCard({required this.entry, required this.onPressed, super.key});

  /// Entrada.
  final JournalEntry entry;

  /// Abre a entrada.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final date = DateFormats.longDateTime(DateFormats.toBahia(entry.createdAt));
    return EavesCard(
      variant: EavesCardVariant.outlined,
      onPressed: onPressed,
      semanticLabel: 'Memória de $date, ${entry.emotion.name}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: EavesSpacing.sm,
        children: <Widget>[
          EavesText(date, variant: EavesTextVariant.subtitle, tone: EavesTextTone.inkStrong),
          EavesChip.tag(label: entry.emotion.name.toUpperCase(), tone: EavesChipTone.brand),
        ],
      ),
    );
  }
}

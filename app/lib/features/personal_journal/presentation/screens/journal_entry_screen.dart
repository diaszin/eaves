import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/core/utils/date_formats.dart';
import 'package:eaves/features/personal_journal/domain/entities/journal_entry.dart';
import 'package:eaves/features/personal_journal/presentation/providers/journal_providers.dart';

/// Leitura de uma entrada do diário.
class JournalEntryScreen extends ConsumerWidget {
  /// Cria a tela da entrada [id].
  const JournalEntryScreen({required this.id, super.key});

  /// Id da entrada.
  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entry = ref.watch(journalEntryProvider(id));
    final loaded = entry.value;
    final date = loaded == null ? null : DateFormats.longDate(DateFormats.toBahia(loaded.createdAt));
    return EavesScaffold(
      title: date ?? 'Minha memória',
      scrollable: true,
      body: switch (entry) {
        AsyncData(:final value) => _EntryBody(entry: value, date: date!),
        AsyncError(:final error) => EavesEmptyState.error(
          message: failureMessageOf(error) ?? 'Não foi possível abrir esta memória.',
          onRetry: () => ref.invalidate(journalEntryProvider(id)),
        ),
        _ => const EavesLoading(),
      },
    );
  }
}

class _EntryBody extends StatefulWidget {
  const _EntryBody({required this.entry, required this.date});

  final JournalEntry entry;
  final String date;

  @override
  State<_EntryBody> createState() => _EntryBodyState();
}

class _EntryBodyState extends State<_EntryBody> {
  late final TextEditingController _content = TextEditingController(text: widget.entry.content ?? '');

  @override
  void dispose() {
    _content.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: EavesSpacing.lg,
      children: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: EavesSpacing.xs,
          children: <Widget>[
            EavesText(widget.date, variant: EavesTextVariant.bodyStrong, tone: EavesTextTone.brand),
            const EavesText(
              'Seu desabafo está seguro aqui',
              variant: EavesTextVariant.headline,
              tone: EavesTextTone.inkStrong,
            ),
            EavesChip.tag(label: widget.entry.emotion.name.toUpperCase(), tone: EavesChipTone.brand),
          ],
        ),
        EavesTextArea(controller: _content, readOnly: true, semanticLabel: 'Conteúdo do desabafo'),
      ],
    );
  }
}

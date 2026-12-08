import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/core/router/app_routes.dart';
import 'package:eaves/features/personal_journal/presentation/providers/journal_providers.dart';
import 'package:eaves/features/personal_journal/presentation/widgets/journal_entry_card.dart';
import 'package:eaves/features/personal_journal/presentation/widgets/journal_intro.dart';

/// Aba "Meu diário".
class JournalScreen extends ConsumerWidget {
  /// Cria a tela.
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(journalEntriesProvider);
    return EavesScaffold(
      title: 'Meu diário',
      scrollable: true,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          JournalIntro(onWrite: () => context.push(AppRoutes.journalCreate)),
          const EavesGap.xl(),
          switch (entries) {
            AsyncData(:final value) when value.isEmpty => const EavesEmptyState(
              message: 'Você ainda não escreveu nenhuma memória.',
              icon: Icons.auto_stories_outlined,
            ),
            AsyncData(:final value) => EavesStaggeredList(
              children: <Widget>[
                for (final entry in value)
                  JournalEntryCard(entry: entry, onPressed: () => context.push(AppRoutes.journalEntry(entry.id))),
              ],
            ),
            AsyncError(:final error) => EavesEmptyState.error(
              message: failureMessageOf(error) ?? 'Não foi possível carregar o diário.',
              onRetry: () => ref.invalidate(journalEntriesProvider),
            ),
            _ => const EavesLoading(),
          },
        ],
      ),
    );
  }
}

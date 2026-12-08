import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/features/personal_journal/presentation/providers/journal_providers.dart';

/// Registra um desabafo.
class CreateJournalEntryController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  /// Envia a entrada.
  Future<void> submit({required String content, required int? emotionId}) async {
    state = const AsyncLoading();
    final result = await ref.read(createJournalEntryUseCaseProvider).call(content: content, emotionId: emotionId);
    if (!ref.mounted) return;
    if (result.isOk) ref.invalidate(journalEntriesProvider);
    state = result.toAsyncValue();
  }
}

/// Provider do [CreateJournalEntryController].
final createJournalEntryControllerProvider = AsyncNotifierProvider.autoDispose<CreateJournalEntryController, void>(
  CreateJournalEntryController.new,
);

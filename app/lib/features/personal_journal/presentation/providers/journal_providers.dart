import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/di/core_providers.dart';
import 'package:eaves/features/personal_journal/data/data_sources/journal_remote_data_source.dart';
import 'package:eaves/features/personal_journal/data/repositories/journal_repository_impl.dart';
import 'package:eaves/features/personal_journal/domain/entities/emotion.dart';
import 'package:eaves/features/personal_journal/domain/entities/journal_entry.dart';
import 'package:eaves/features/personal_journal/domain/repositories/journal_repository.dart';
import 'package:eaves/features/personal_journal/domain/use_cases/create_journal_entry_use_case.dart';
import 'package:eaves/features/personal_journal/domain/use_cases/get_emotions_use_case.dart';
import 'package:eaves/features/personal_journal/domain/use_cases/get_journal_entries_use_case.dart';
import 'package:eaves/features/personal_journal/domain/use_cases/get_journal_entry_use_case.dart';

// Composição de dependências da feature personal_journal (data → domain).

/// Repositório do diário.
final journalRepositoryProvider = Provider<JournalRepository>(
  (ref) => JournalRepositoryImpl(JournalRemoteDataSource(ref.watch(dioProvider))),
);

/// Listar emoções.
final getEmotionsUseCaseProvider = Provider((ref) => GetEmotionsUseCase(ref.watch(journalRepositoryProvider)));

/// Listar entradas.
final getJournalEntriesUseCaseProvider = Provider(
  (ref) => GetJournalEntriesUseCase(ref.watch(journalRepositoryProvider)),
);

/// Buscar entrada.
final getJournalEntryUseCaseProvider = Provider((ref) => GetJournalEntryUseCase(ref.watch(journalRepositoryProvider)));

/// Registrar entrada.
final createJournalEntryUseCaseProvider = Provider(
  (ref) => CreateJournalEntryUseCase(ref.watch(journalRepositoryProvider)),
);

/// Emoções (`["emotions", "category"]`).
final emotionsProvider = FutureProvider.autoDispose<List<Emotion>>(
  (ref) async => (await ref.watch(getEmotionsUseCaseProvider).call()).getOrThrow(),
);

/// Entradas do diário (`["personal-journal", "view"]`).
final journalEntriesProvider = FutureProvider.autoDispose<List<JournalEntry>>(
  (ref) async => (await ref.watch(getJournalEntriesUseCaseProvider).call()).getOrThrow(),
);

/// Uma entrada (`["personal-journal", {id}]`).
final journalEntryProvider = FutureProvider.autoDispose.family<JournalEntry, int>(
  (ref, id) async => (await ref.watch(getJournalEntryUseCaseProvider).call(id)).getOrThrow(),
);

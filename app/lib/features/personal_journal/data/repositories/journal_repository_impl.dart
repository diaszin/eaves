import 'package:eaves/core/error/result.dart';
import 'package:eaves/core/network/dio_error_mapper.dart';
import 'package:eaves/features/personal_journal/data/data_sources/journal_remote_data_source.dart';
import 'package:eaves/features/personal_journal/domain/entities/emotion.dart';
import 'package:eaves/features/personal_journal/domain/entities/journal_entry.dart';
import 'package:eaves/features/personal_journal/domain/repositories/journal_repository.dart';

/// Implementação de [JournalRepository] sobre a API.
class JournalRepositoryImpl implements JournalRepository {
  /// Cria o repositório.
  const JournalRepositoryImpl(this._remote);

  final JournalRemoteDataSource _remote;

  @override
  Future<Result<List<Emotion>>> getEmotions() =>
      guardRequest(() async => (await _remote.getEmotions()).map((model) => model.toEntity()).toList());

  @override
  Future<Result<List<JournalEntry>>> getEntries() =>
      guardRequest(() async => (await _remote.getEntries()).map((model) => model.toEntity()).toList());

  @override
  Future<Result<JournalEntry>> getEntry(int id) => guardRequest(() async => (await _remote.getEntry(id)).toEntity());

  @override
  Future<Result<void>> create({required String content, required int emotionId}) =>
      guardRequest(() => _remote.create(content: content, emotionId: emotionId));
}

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/di/core_providers.dart';
import 'package:eaves/features/surveys/data/data_sources/survey_remote_data_source.dart';
import 'package:eaves/features/surveys/data/repositories/survey_repository_impl.dart';
import 'package:eaves/features/surveys/domain/entities/phq_question.dart';
import 'package:eaves/features/surveys/domain/repositories/survey_repository.dart';
import 'package:eaves/features/surveys/domain/use_cases/get_phq_questions_use_case.dart';
import 'package:eaves/features/surveys/domain/use_cases/is_daily_phq_answered_use_case.dart';
import 'package:eaves/features/surveys/domain/use_cases/submit_daily_phq_use_case.dart';
import 'package:eaves/features/surveys/domain/use_cases/verify_needs_phq9_use_case.dart';

// Composição de dependências da feature surveys (data → domain).

/// Repositório de questionários.
final surveyRepositoryProvider = Provider<SurveyRepository>(
  (ref) => SurveyRepositoryImpl(SurveyRemoteDataSource(ref.watch(dioProvider))),
);

/// Perguntas do PHQ.
final getPhqQuestionsUseCaseProvider = Provider((ref) => GetPhqQuestionsUseCase(ref.watch(surveyRepositoryProvider)));

/// Decisão PHQ-2 → PHQ-9.
final verifyNeedsPhq9UseCaseProvider = Provider((ref) => VerifyNeedsPhq9UseCase(ref.watch(surveyRepositoryProvider)));

/// Envio do questionário diário.
final submitDailyPhqUseCaseProvider = Provider((ref) => SubmitDailyPhqUseCase(ref.watch(surveyRepositoryProvider)));

/// Questionário diário respondido?
final isDailyPhqAnsweredUseCaseProvider = Provider(
  (ref) => IsDailyPhqAnsweredUseCase(ref.watch(surveyRepositoryProvider)),
);

/// Perguntas (`["survey", "phq"]`).
final phqQuestionsProvider = FutureProvider.autoDispose<List<PhqQuestion>>(
  (ref) async => (await ref.watch(getPhqQuestionsUseCaseProvider).call()).getOrThrow(),
);

/// Se o questionário de hoje já foi respondido (`["survey", "daily", "phq", "answered"]`).
final dailyPhqAnsweredProvider = FutureProvider.autoDispose<bool>(
  (ref) async => (await ref.watch(isDailyPhqAnsweredUseCaseProvider).call()).getOrThrow(),
);

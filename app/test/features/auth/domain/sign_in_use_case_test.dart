import 'package:eaves/core/error/failure.dart';
import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/auth/domain/entities/auth_session.dart';
import 'package:eaves/features/auth/domain/entities/auth_token.dart';
import 'package:eaves/features/auth/domain/entities/auth_user.dart';
import 'package:eaves/features/auth/domain/repositories/auth_repository.dart';
import 'package:eaves/features/auth/domain/repositories/session_repository.dart';
import 'package:eaves/features/auth/domain/use_cases/sign_in_use_case.dart';
import 'package:eaves/features/auth/domain/value_objects/user_role.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

class _MockSessionRepository extends Mock implements SessionRepository {}

void main() {
  const token = AuthToken(accessToken: 'jwt', expiresInSeconds: 3600);
  final session = AuthSession(
    accessToken: 'jwt',
    expiresAt: DateTime(2026, 12, 8, 11),
    user: const AuthUser(id: '1', fullName: 'Maria', role: UserRole.patient),
  );

  late _MockAuthRepository auth;
  late _MockSessionRepository sessions;
  late SignInUseCase useCase;

  setUpAll(() => registerFallbackValue(token));

  setUp(() {
    auth = _MockAuthRepository();
    sessions = _MockSessionRepository();
    useCase = SignInUseCase(auth, sessions);
  });

  test('autentica e salva a sessão', () async {
    when(() => auth.signIn(email: 'a@b.com', password: '12345678')).thenAnswer((_) async => const Result.ok(token));
    when(() => sessions.save(token)).thenAnswer((_) async => Result.ok(session));

    final result = await useCase(email: 'a@b.com', password: '12345678');

    expect(result.valueOrNull, session);
    verify(() => sessions.save(token)).called(1);
  });

  test('não salva sessão quando a API recusa', () async {
    when(
      () => auth.signIn(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) async => const Result.err(UnauthorizedFailure('Credenciais inválidas')));

    final result = await useCase(email: 'a@b.com', password: 'errada12');

    expect(result.failureOrNull, isA<UnauthorizedFailure>());
    verifyNever(() => sessions.save(any()));
  });
}

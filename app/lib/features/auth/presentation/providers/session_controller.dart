import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/di/core_providers.dart';
import 'package:eaves/features/auth/domain/entities/auth_session.dart';
import 'package:eaves/features/auth/domain/entities/auth_user.dart';
import 'package:eaves/features/auth/presentation/providers/auth_providers.dart';

/// Situação da sessão.
enum SessionStatus {
  /// Lendo a sessão salva.
  restoring,

  /// Autenticado.
  authenticated,

  /// Sem sessão.
  unauthenticated,
}

/// Estado da sessão.
@immutable
class SessionState {
  /// Cria o estado.
  const SessionState._(this.status, this.session);

  /// Restaurando.
  const SessionState.restoring() : this._(SessionStatus.restoring, null);

  /// Sem sessão.
  const SessionState.unauthenticated() : this._(SessionStatus.unauthenticated, null);

  /// Autenticado.
  const SessionState.authenticated(AuthSession session) : this._(SessionStatus.authenticated, session);

  /// Situação.
  final SessionStatus status;

  /// Sessão (quando autenticado).
  final AuthSession? session;

  /// Usuário autenticado.
  AuthUser? get user => session?.user;

  /// Se está autenticado.
  bool get isAuthenticated => status == SessionStatus.authenticated;
}

/// Controla a sessão do app (porte de `AuthProvider.tsx`).
///
/// Restaura a sessão salva na inicialização, revalida a cada 60 s e quando o
/// app volta ao primeiro plano, e encerra a sessão quando a API rejeita o
/// token (401/403).
class SessionController extends Notifier<SessionState> {
  /// Intervalo de revalidação.
  static const Duration checkInterval = Duration(seconds: 60);

  Timer? _timer;
  AppLifecycleListener? _lifecycle;

  @override
  SessionState build() {
    final tokens = ref.read(accessTokenHolderProvider)..onUnauthorized = () => unawaited(signOut());
    ref.onDispose(() {
      _timer?.cancel();
      _lifecycle?.dispose();
      tokens.onUnauthorized = null;
    });
    unawaited(_restore());
    return const SessionState.restoring();
  }

  Future<void> _restore() async {
    AuthSession? session;
    try {
      session = await ref.read(restoreSessionUseCaseProvider).call();
    } on Object {
      session = null;
    }
    if (!ref.mounted) return;
    _apply(session);
    _startMonitoring();
  }

  void _startMonitoring() {
    _timer?.cancel();
    _timer = Timer.periodic(checkInterval, (_) => checkSession());
    _lifecycle ??= AppLifecycleListener(onStateChange: (_) => checkSession());
  }

  void _apply(AuthSession? session) {
    ref.read(accessTokenHolderProvider).token = session?.accessToken;
    state = session == null ? const SessionState.unauthenticated() : SessionState.authenticated(session);
  }

  /// Registra uma sessão recém-criada (login).
  void signedIn(AuthSession session) {
    _apply(session);
    _startMonitoring();
  }

  /// Encerra a sessão.
  Future<void> signOut() async {
    try {
      await ref.read(signOutUseCaseProvider).call();
    } finally {
      if (ref.mounted) _apply(null);
    }
  }

  /// Encerra a sessão se ela tiver expirado.
  Future<void> checkSession() async {
    final session = state.session;
    if (session != null && session.isExpiredAt(ref.read(clockProvider)())) {
      await signOut();
    }
  }
}

/// Sessão atual.
final sessionControllerProvider = NotifierProvider<SessionController, SessionState>(SessionController.new);

/// Usuário autenticado (ou `null`).
final authUserProvider = Provider<AuthUser?>((ref) => ref.watch(sessionControllerProvider).user);

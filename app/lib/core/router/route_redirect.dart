import 'package:eaves/core/router/app_routes.dart';

/// Situação da sessão vista pelo roteador.
enum RouteAuthState {
  /// Restaurando a sessão salva.
  restoring,

  /// Autenticado.
  authenticated,

  /// Sem sessão.
  unauthenticated,
}

/// Decide para onde redirecionar [uri] (ou `null` para seguir).
///
/// - Enquanto a sessão é restaurada, mostra o splash (guardando o destino em `from`).
/// - Sem sessão, só as rotas públicas são acessíveis.
/// - Com sessão, as rotas só de visitante levam ao início.
/// - Consultas exigem um papel que possa agendar.
String? resolveRedirect({required Uri uri, required RouteAuthState auth, required bool canBookAppointments}) {
  final path = uri.path;
  final atSplash = path == AppRoutes.splash;

  switch (auth) {
    case RouteAuthState.restoring:
      if (atSplash) return null;
      return Uri(path: AppRoutes.splash, queryParameters: <String, String>{'from': uri.toString()}).toString();

    case RouteAuthState.unauthenticated:
      if (AppRoutes.public.contains(path)) return null;
      return AppRoutes.signIn;

    case RouteAuthState.authenticated:
      if (atSplash) return _safeFrom(uri.queryParameters['from'], canBookAppointments) ?? AppRoutes.home;
      if (AppRoutes.guestOnly.contains(path)) return AppRoutes.home;
      if (!canBookAppointments && _isAppointments(path)) return AppRoutes.home;
      return null;
  }
}

bool _isAppointments(String path) => path == AppRoutes.appointments || path.startsWith('${AppRoutes.appointments}/');

String? _safeFrom(String? from, bool canBookAppointments) {
  if (from == null) return null;
  final target = Uri.tryParse(from);
  if (target == null || target.hasScheme || target.hasAuthority || !target.path.startsWith('/')) return null;
  if (target.path == AppRoutes.splash || AppRoutes.guestOnly.contains(target.path)) return null;
  if (!canBookAppointments && _isAppointments(target.path)) return null;
  return target.toString();
}

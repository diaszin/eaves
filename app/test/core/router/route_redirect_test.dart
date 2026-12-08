import 'package:eaves/core/router/app_routes.dart';
import 'package:eaves/core/router/route_redirect.dart';
import 'package:flutter_test/flutter_test.dart';

String? _redirect(String location, RouteAuthState auth, {bool canBook = true}) =>
    resolveRedirect(uri: Uri.parse(location), auth: auth, canBookAppointments: canBook);

void main() {
  group('restaurando a sessão', () {
    test('mostra o splash guardando o destino', () {
      final target = _redirect('/journal/3', RouteAuthState.restoring);
      expect(Uri.parse(target!).path, AppRoutes.splash);
      expect(Uri.parse(target).queryParameters['from'], '/journal/3');
    });

    test('não redireciona o próprio splash', () {
      expect(_redirect(AppRoutes.splash, RouteAuthState.restoring), isNull);
    });
  });

  group('sem sessão', () {
    test('rotas protegidas vão para o login', () {
      expect(_redirect(AppRoutes.home, RouteAuthState.unauthenticated), AppRoutes.signIn);
      expect(_redirect('/profile/menu', RouteAuthState.unauthenticated), AppRoutes.signIn);
      expect(_redirect(AppRoutes.splash, RouteAuthState.unauthenticated), AppRoutes.signIn);
    });

    test('rotas públicas seguem (inclusive links de e-mail)', () {
      expect(_redirect('/reset-password?token=abc', RouteAuthState.unauthenticated), isNull);
      expect(_redirect(AppRoutes.legalTerms, RouteAuthState.unauthenticated), isNull);
      expect(_redirect('/sign-up?email=a@b.com', RouteAuthState.unauthenticated), isNull);
    });
  });

  group('autenticado', () {
    test('rotas só de visitante vão para o início', () {
      expect(_redirect(AppRoutes.signIn, RouteAuthState.authenticated), AppRoutes.home);
      expect(_redirect(AppRoutes.signUp, RouteAuthState.authenticated), AppRoutes.home);
    });

    test('splash volta ao destino guardado', () {
      expect(_redirect('/splash?from=%2Fjournal%2F3', RouteAuthState.authenticated), '/journal/3');
      expect(_redirect(AppRoutes.splash, RouteAuthState.authenticated), AppRoutes.home);
    });

    test('ignora destinos externos ou só de visitante', () {
      expect(_redirect('/splash?from=https%3A%2F%2Fevil.com', RouteAuthState.authenticated), AppRoutes.home);
      expect(_redirect('/splash?from=%2Fsign-in', RouteAuthState.authenticated), AppRoutes.home);
    });

    test('consultas exigem papel que possa agendar (aba oculta para estagiário)', () {
      expect(_redirect(AppRoutes.appointments, RouteAuthState.authenticated, canBook: false), AppRoutes.home);
      expect(_redirect('/appointments/create?id=1', RouteAuthState.authenticated, canBook: false), AppRoutes.home);
      expect(_redirect(AppRoutes.appointments, RouteAuthState.authenticated), isNull);
    });

    test('termos e redefinição de senha continuam acessíveis', () {
      expect(_redirect(AppRoutes.legalTerms, RouteAuthState.authenticated), isNull);
      expect(_redirect('/reset-password?token=x', RouteAuthState.authenticated), isNull);
    });
  });
}

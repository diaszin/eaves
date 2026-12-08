import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:eaves/core/router/app_routes.dart';
import 'package:eaves/core/router/route_redirect.dart';
import 'package:eaves/features/appointments/domain/entities/professional.dart';
import 'package:eaves/features/appointments/presentation/screens/appointments_screen.dart';
import 'package:eaves/features/appointments/presentation/screens/create_appointment_screen.dart';
import 'package:eaves/features/auth/presentation/providers/session_controller.dart';
import 'package:eaves/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:eaves/features/auth/presentation/screens/reset_password_screen.dart';
import 'package:eaves/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:eaves/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:eaves/features/auth/presentation/screens/splash_screen.dart';
import 'package:eaves/features/home/presentation/screens/home_screen.dart';
import 'package:eaves/features/home/presentation/screens/home_shell_screen.dart';
import 'package:eaves/features/legal/presentation/screens/legal_terms_screen.dart';
import 'package:eaves/features/personal_journal/presentation/screens/create_journal_entry_screen.dart';
import 'package:eaves/features/personal_journal/presentation/screens/journal_entry_screen.dart';
import 'package:eaves/features/personal_journal/presentation/screens/journal_screen.dart';
import 'package:eaves/features/profile/presentation/screens/change_password_screen.dart';
import 'package:eaves/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:eaves/features/profile/presentation/screens/profile_menu_screen.dart';
import 'package:eaves/features/surveys/presentation/screens/phq_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// Transição padrão: fade de [EavesMotion.page] (desligada com "reduzir movimento").
Page<void> _fadePage(GoRouterState state, Widget child, {bool fullscreenDialog = false}) => CustomTransitionPage<void>(
  key: state.pageKey,
  name: state.name,
  arguments: state.uri.toString(),
  fullscreenDialog: fullscreenDialog,
  transitionDuration: EavesMotion.page,
  reverseTransitionDuration: EavesMotion.page,
  child: child,
  transitionsBuilder: (context, animation, secondaryAnimation, child) => context.eavesReduceMotion
      ? child
      : FadeTransition(
          opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
          child: child,
        ),
);

GoRoute _route(String path, Widget Function(GoRouterState state) build, {bool fullscreenDialog = false}) => GoRoute(
  path: path,
  parentNavigatorKey: _rootNavigatorKey,
  pageBuilder: (context, state) => _fadePage(state, build(state), fullscreenDialog: fullscreenDialog),
);

bool _flag(String? value) => value == '1' || value == 'true';

/// Notifica o go_router quando a sessão muda.
class _SessionRefresh extends ChangeNotifier {
  void refresh() => notifyListeners();
}

/// Roteador do app (mesmos paths do app Expo).
final appRouterProvider = Provider<GoRouter>((ref) {
  final refresh = _SessionRefresh();
  ref
    ..listen(sessionControllerProvider, (_, _) => refresh.refresh())
    ..onDispose(refresh.dispose);

  final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.home,
    refreshListenable: refresh,
    redirect: (context, state) {
      final session = ref.read(sessionControllerProvider);
      return resolveRedirect(
        uri: state.uri,
        auth: switch (session.status) {
          SessionStatus.restoring => RouteAuthState.restoring,
          SessionStatus.authenticated => RouteAuthState.authenticated,
          SessionStatus.unauthenticated => RouteAuthState.unauthenticated,
        },
        canBookAppointments: session.user?.role.canBookAppointments ?? false,
      );
    },
    routes: <RouteBase>[
      _route(AppRoutes.splash, (_) => const SplashScreen()),
      _route(AppRoutes.signIn, (_) => const SignInScreen()),
      _route(
        AppRoutes.signUp,
        (state) => SignUpScreen(
          email: state.uri.queryParameters['email'],
          redirectedByMicrosoft: _flag(state.uri.queryParameters['redirectByMicrosoftLogin']),
        ),
      ),
      _route(AppRoutes.forgotPassword, (_) => const ForgotPasswordScreen()),
      _route(AppRoutes.resetPassword, (state) => ResetPasswordScreen(token: state.uri.queryParameters['token'])),
      _route(AppRoutes.legalTerms, (_) => const LegalTermsScreen()),
      StatefulShellRoute.indexedStack(
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state, navigationShell) =>
            _fadePage(state, HomeShellScreen(navigationShell: navigationShell)),
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[GoRoute(path: AppRoutes.home, builder: (_, _) => const HomeScreen())],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.journal,
                builder: (_, _) => const JournalScreen(),
                routes: <RouteBase>[
                  _route('create', (_) => const CreateJournalEntryScreen()),
                  GoRoute(
                    path: ':id',
                    parentNavigatorKey: _rootNavigatorKey,
                    redirect: (_, state) =>
                        int.tryParse(state.pathParameters['id'] ?? '') == null ? AppRoutes.journal : null,
                    pageBuilder: (context, state) =>
                        _fadePage(state, JournalEntryScreen(id: int.parse(state.pathParameters['id']!))),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.appointments,
                builder: (_, _) => const AppointmentsScreen(),
                routes: <RouteBase>[
                  GoRoute(
                    path: 'create',
                    parentNavigatorKey: _rootNavigatorKey,
                    redirect: (_, state) =>
                        int.tryParse(state.uri.queryParameters['id'] ?? '') == null ? AppRoutes.appointments : null,
                    pageBuilder: (context, state) => _fadePage(
                      state,
                      CreateAppointmentScreen(
                        professional: Professional(
                          id: int.parse(state.uri.queryParameters['id']!),
                          fullName: state.uri.queryParameters['fullname'] ?? '',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      _route(AppRoutes.phq, (_) => const PhqScreen(), fullscreenDialog: true),
      _route(AppRoutes.profileMenu, (_) => const ProfileMenuScreen()),
      _route(AppRoutes.profileEdit, (_) => const EditProfileScreen()),
      _route(AppRoutes.profileChangePassword, (_) => const ChangePasswordScreen()),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

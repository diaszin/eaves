import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:eaves/features/auth/presentation/providers/session_controller.dart';

/// Abas do app autenticado: Início, Meu diário e Procurar consultas (esta só
/// para quem pode agendar).
class HomeShellScreen extends ConsumerWidget {
  /// Cria o shell sobre o [navigationShell] do go_router.
  const HomeShellScreen({required this.navigationShell, super.key});

  /// Navegação com estado por aba.
  final StatefulNavigationShell navigationShell;

  /// Índice do ramo de consultas em `StatefulShellRoute`.
  static const int appointmentsBranch = 2;

  static const List<EavesNavDestination> _destinations = <EavesNavDestination>[
    EavesNavDestination(icon: Icons.home_outlined, selectedIcon: Icons.home, label: 'Início'),
    EavesNavDestination(icon: Icons.auto_stories_outlined, selectedIcon: Icons.auto_stories, label: 'Meu diário'),
    EavesNavDestination(icon: Icons.healing_outlined, selectedIcon: Icons.healing, label: 'Procurar consultas'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canBook = ref.watch(authUserProvider)?.role.canBookAppointments ?? false;
    final branches = <int>[0, 1, if (canBook) appointmentsBranch];
    final selected = branches.indexOf(navigationShell.currentIndex);

    return EavesScaffold(
      padded: false,
      scrollable: false,
      body: navigationShell,
      bottomNavigationBar: EavesNavigationBar(
        destinations: <EavesNavDestination>[for (final branch in branches) _destinations[branch]],
        selectedIndex: selected < 0 ? 0 : selected,
        onSelected: (index) {
          final branch = branches[index];
          navigationShell.goBranch(branch, initialLocation: branch == navigationShell.currentIndex);
        },
      ),
    );
  }
}

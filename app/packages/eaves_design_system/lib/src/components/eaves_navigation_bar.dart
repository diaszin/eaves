import 'package:material_ui/material_ui.dart';

/// Destino da barra de navegação inferior.
@immutable
class EavesNavDestination {
  /// Cria um destino.
  const EavesNavDestination({required this.icon, required this.label, this.selectedIcon});

  /// Ícone.
  final IconData icon;

  /// Ícone quando selecionado.
  final IconData? selectedIcon;

  /// Rótulo.
  final String label;
}

/// Barra de navegação inferior (abas).
class EavesNavigationBar extends StatelessWidget {
  /// Cria a barra.
  const EavesNavigationBar({
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
    super.key,
  });

  /// Destinos.
  final List<EavesNavDestination> destinations;

  /// Índice selecionado.
  final int selectedIndex;

  /// Seleção.
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: onSelected,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: <Widget>[
        for (final destination in destinations)
          NavigationDestination(
            icon: Icon(destination.icon),
            selectedIcon: Icon(destination.selectedIcon ?? destination.icon),
            label: destination.label,
          ),
      ],
    );
  }
}

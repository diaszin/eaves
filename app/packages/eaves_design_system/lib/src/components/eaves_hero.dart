import 'package:material_ui/material_ui.dart';

/// Transição compartilhada entre telas (ex.: card do profissional → tela de
/// agendamento). Durante o voo o conteúdo mantém o tema de texto.
class EavesHero extends StatelessWidget {
  /// Cria o hero com a [tag] compartilhada pelas duas telas.
  const EavesHero({required this.tag, required this.child, super.key});

  /// Identificador compartilhado.
  final Object tag;

  /// Conteúdo.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: tag,
      transitionOnUserGestures: true,
      flightShuttleBuilder: (flightContext, animation, direction, fromContext, toContext) {
        final hero = (direction == HeroFlightDirection.push ? toContext : fromContext).widget as Hero;
        return Material(type: MaterialType.transparency, child: hero.child);
      },
      child: child,
    );
  }
}

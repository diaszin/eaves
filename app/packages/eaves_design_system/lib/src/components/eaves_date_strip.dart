import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/components/eaves_date_tile.dart';
import 'package:eaves_design_system/src/tokens/eaves_sizes.dart';
import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';

/// Faixa horizontal e infinita de dias a partir de [firstDay].
class EavesDateStrip extends StatelessWidget {
  /// Cria a faixa.
  const EavesDateStrip({
    required this.firstDay,
    required this.selected,
    required this.onSelected,
    this.loadingDay,
    this.enabled = true,
    super.key,
  });

  /// Primeiro dia exibido.
  final DateTime firstDay;

  /// Dia selecionado.
  final DateTime? selected;

  /// Chamado ao tocar em um dia.
  final ValueChanged<DateTime> onSelected;

  /// Dia cujo conteúdo está carregando (mostra indicador no bloco).
  final DateTime? loadingDay;

  /// Se os blocos aceitam toque.
  final bool enabled;

  static bool _sameDay(DateTime? a, DateTime b) =>
      a != null && a.year == b.year && a.month == b.month && a.day == b.day;

  static String _short(String pattern, DateTime date) {
    final value = DateFormat(pattern, 'pt_BR').format(date).replaceAll('.', '');
    return value.isEmpty ? value : '${value[0].toUpperCase()}${value.substring(1).toLowerCase()}';
  }

  @override
  Widget build(BuildContext context) {
    final start = DateTime(firstDay.year, firstDay.month, firstDay.day);
    return SizedBox(
      height: EavesSizes.dateTileHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final day = DateTime(start.year, start.month, start.day + index);
          final weekday = _short('EEE', day);
          final date = DateFormat('dd/MM', 'pt_BR').format(day);
          return Padding(
            padding: EdgeInsetsDirectional.only(start: index == 0 ? 0 : EavesSpacing.sm),
            child: EavesDateTile(
              weekday: weekday,
              date: date,
              selected: _sameDay(selected, day),
              loading: _sameDay(loadingDay, day),
              semanticLabel: 'Selecionar $weekday, $date',
              onPressed: enabled ? () => onSelected(day) : null,
            ),
          );
        },
      ),
    );
  }
}

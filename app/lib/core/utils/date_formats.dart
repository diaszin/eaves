import 'package:intl/intl.dart';

/// Formatações de data em pt-BR usadas nas telas.
abstract final class DateFormats {
  /// Deslocamento fixo de America/Bahia (UTC−3, sem horário de verão).
  static const Duration bahiaOffset = Duration(hours: -3);

  /// Converte para o horário de America/Bahia (como o app RN fazia no diário).
  static DateTime toBahia(DateTime value) => value.toUtc().add(bahiaOffset);

  static String _capitalize(String value) => value.isEmpty ? value : '${value[0].toUpperCase()}${value.substring(1)}';

  static String _short(String pattern, DateTime date) =>
      _capitalize(DateFormat(pattern, 'pt_BR').format(date).replaceAll('.', ''));

  /// "Seg, 8 Dez".
  static String weekdayDayMonth(DateTime date) => '${_short('EEE', date)}, ${date.day} ${_short('MMM', date)}';

  /// "Seg".
  static String weekdayShort(DateTime date) => _short('EEE', date);

  /// "08/12".
  static String dayMonth(DateTime date) => DateFormat('dd/MM', 'pt_BR').format(date);

  /// "14:30".
  static String time(DateTime date) => DateFormat('HH:mm', 'pt_BR').format(date);

  /// "08 de dezembro".
  static String dayLongMonth(DateTime date) => DateFormat("dd 'de' MMMM", 'pt_BR').format(date);

  /// "8 de dezembro de 2026".
  static String longDate(DateTime date) => DateFormat.yMMMMd('pt_BR').format(date);

  /// "8 de dezembro de 2026 14:30".
  static String longDateTime(DateTime date) => '${longDate(date)} ${time(date)}';

  /// Se [a] e [b] caem no mesmo dia.
  static bool isSameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;
}

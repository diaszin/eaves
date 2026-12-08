/// Regras de data de nascimento.
abstract final class BirthDate {
  /// Idade mínima para cadastro.
  static const int minimumAge = 18;

  /// Se quem nasceu em [birthDate] tem pelo menos [minimumAge] anos em [today].
  static bool isAdult(DateTime birthDate, DateTime today) {
    var age = today.year - birthDate.year;
    final hadBirthday = today.month > birthDate.month || (today.month == birthDate.month && today.day >= birthDate.day);
    if (!hadBirthday) age--;
    return age >= minimumAge;
  }
}

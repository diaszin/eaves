/// Raça/cor (autodeclaração).
enum Race {
  /// Preta.
  preta('preta'),

  /// Parda.
  parda('parda'),

  /// Amarela.
  amarela('amarela'),

  /// Indígena.
  indigena('indigena'),

  /// Branca.
  branca('branca'),

  /// Prefiro não informar.
  naoInformada('nenhuma');

  const Race(this.apiValue);

  /// Valor enviado à API.
  final String apiValue;

  /// Converte o valor da API.
  static Race? fromApi(String? value) {
    for (final race in Race.values) {
      if (race.apiValue == value) return race;
    }
    return null;
  }
}

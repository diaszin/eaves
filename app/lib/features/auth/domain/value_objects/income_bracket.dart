/// Faixa de renda familiar.
enum IncomeBracket {
  /// Até 2 salários mínimos.
  ate2('ate-2-salarios-minimos'),

  /// De 2 a 5 salários mínimos.
  de2a5('de-2-a-5-salarios-minimos'),

  /// Mais de 5 salários mínimos.
  maisDe5('mais-de-5'),

  /// Mais de 10 salários mínimos.
  maisDe10('mais-de-10'),

  /// Mais de 10 a 20 salários mínimos.
  maisDe10a20('mais-de-10-a-20'),

  /// Mais de 20 salários mínimos.
  maisDe20('mais-de-20'),

  /// Sem rendimento.
  semRendimento('sem-rendimento');

  const IncomeBracket(this.apiValue);

  /// Valor enviado à API.
  final String apiValue;

  /// Converte o valor da API.
  static IncomeBracket? fromApi(String? value) {
    for (final bracket in IncomeBracket.values) {
      if (bracket.apiValue == value) return bracket;
    }
    return null;
  }
}

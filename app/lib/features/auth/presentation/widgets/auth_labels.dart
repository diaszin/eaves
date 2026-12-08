import 'package:eaves/features/auth/domain/value_objects/income_bracket.dart';
import 'package:eaves/features/auth/domain/value_objects/race.dart';
import 'package:eaves/features/auth/domain/value_objects/user_role.dart';

/// Rótulos de [Race].
extension RaceLabel on Race {
  /// Rótulo em pt-BR.
  String get label => switch (this) {
    Race.preta => 'Preta',
    Race.parda => 'Parda',
    Race.amarela => 'Amarela',
    Race.indigena => 'Indígena',
    Race.branca => 'Branca',
    Race.naoInformada => 'Prefiro não informar',
  };
}

/// Rótulos de [IncomeBracket].
extension IncomeBracketLabel on IncomeBracket {
  /// Rótulo em pt-BR.
  String get label => switch (this) {
    IncomeBracket.ate2 => 'Até 2 salários mínimos',
    IncomeBracket.de2a5 => 'De 2 a 5 salários mínimos',
    IncomeBracket.maisDe5 => 'Mais de 5 salários mínimos',
    IncomeBracket.maisDe10 => 'Mais de 10 salários mínimos',
    IncomeBracket.maisDe10a20 => 'Mais de 10 a 20 salários mínimos',
    IncomeBracket.maisDe20 => 'Mais de 20 salários mínimos',
    IncomeBracket.semRendimento => 'Sem rendimento',
  };
}

/// Rótulos de [UserRole].
extension UserRoleLabel on UserRole {
  /// Rótulo em pt-BR.
  String get label => switch (this) {
    UserRole.patient => 'Paciente',
    UserRole.lobby => 'Recepção',
    UserRole.trainee => 'Estagiário',
    UserRole.professor => 'Professor',
    UserRole.coordinator => 'Coordenação',
    UserRole.unknown => 'Usuário',
  };
}

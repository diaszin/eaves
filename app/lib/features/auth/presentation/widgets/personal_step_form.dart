import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';

import 'package:eaves/features/auth/domain/value_objects/income_bracket.dart';
import 'package:eaves/features/auth/domain/value_objects/race.dart';
import 'package:eaves/features/auth/presentation/validators/auth_validators.dart';
import 'package:eaves/features/auth/presentation/widgets/auth_labels.dart';
import 'package:eaves/features/auth/presentation/widgets/sign_up_draft.dart';

/// Etapa 1 do cadastro: dados pessoais.
class PersonalStepForm extends StatefulWidget {
  /// Cria a etapa.
  const PersonalStepForm({required this.draft, required this.onNext, required this.today, super.key});

  /// Rascunho.
  final SignUpDraft draft;

  /// Avançar.
  final VoidCallback onNext;

  /// Data de hoje (para a validação de idade).
  final DateTime today;

  @override
  State<PersonalStepForm> createState() => _PersonalStepFormState();
}

class _PersonalStepFormState extends State<PersonalStepForm> {
  final _formKey = GlobalKey<FormState>();

  void _next() {
    if (_formKey.currentState?.validate() ?? false) widget.onNext();
  }

  @override
  Widget build(BuildContext context) {
    final draft = widget.draft;
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: EavesSpacing.lg,
        children: <Widget>[
          EavesTextField(
            label: 'Nome completo',
            controller: draft.fullName,
            hint: 'Maria da Silva',
            textCapitalization: TextCapitalization.words,
            autofillHints: const <String>[AutofillHints.name],
            textInputAction: TextInputAction.next,
            validator: AuthValidators.fullName,
          ),
          EavesMaskedField(
            label: 'CPF',
            mask: EavesMask.cpf,
            controller: draft.document,
            hint: '123.456.789-00',
            textInputAction: TextInputAction.next,
            validator: AuthValidators.cpf,
          ),
          EavesDateField(
            label: 'Data de nascimento',
            initialValue: draft.birthDate,
            firstDate: DateTime(1900),
            lastDate: widget.today,
            onChanged: (date) => draft.birthDate = date,
            validator: (date) => AuthValidators.birthDate(date, widget.today),
          ),
          EavesDropdown<Race>(
            label: 'Raça',
            value: draft.race,
            items: <EavesDropdownItem<Race>>[
              for (final race in Race.values) EavesDropdownItem<Race>(value: race, label: race.label),
            ],
            onChanged: (race) => setState(() => draft.race = race ?? draft.race),
          ),
          EavesDropdown<IncomeBracket>(
            label: 'Faixa salarial',
            value: draft.incomeBracket,
            items: <EavesDropdownItem<IncomeBracket>>[
              for (final bracket in IncomeBracket.values)
                EavesDropdownItem<IncomeBracket>(value: bracket, label: bracket.label),
            ],
            onChanged: (bracket) => setState(() => draft.incomeBracket = bracket ?? draft.incomeBracket),
          ),
          EavesButton(label: 'Avançar', onPressed: _next),
        ],
      ),
    );
  }
}

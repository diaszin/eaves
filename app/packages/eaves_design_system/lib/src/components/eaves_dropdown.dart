import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/components/eaves_field_label.dart';
import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_radius.dart';

/// Opção de um [EavesDropdown].
@immutable
class EavesDropdownItem<T> {
  /// Cria uma opção.
  const EavesDropdownItem({required this.value, required this.label});

  /// Valor.
  final T value;

  /// Texto exibido.
  final String label;
}

/// Seletor com rótulo.
class EavesDropdown<T> extends StatelessWidget {
  /// Cria um seletor.
  const EavesDropdown({
    required this.label,
    required this.items,
    required this.value,
    required this.onChanged,
    this.validator,
    super.key,
  });

  /// Rótulo.
  final String label;

  /// Opções.
  final List<EavesDropdownItem<T>> items;

  /// Valor atual.
  final T? value;

  /// Mudança de valor.
  final ValueChanged<T?>? onChanged;

  /// Validação.
  final FormFieldValidator<T>? validator;

  @override
  Widget build(BuildContext context) {
    return EavesFieldLabel(
      label: label,
      enabled: onChanged != null,
      child: DropdownButtonFormField<T>(
        initialValue: value,
        isExpanded: true,
        validator: validator,
        onChanged: onChanged,
        borderRadius: EavesRadius.all(EavesRadius.md),
        dropdownColor: EavesColors.surface,
        icon: const Icon(Icons.expand_more, color: EavesColors.muted),
        style: EavesFieldStyle.input,
        decoration: EavesFieldStyle.decoration(),
        items: <DropdownMenuItem<T>>[
          for (final item in items) DropdownMenuItem<T>(value: item.value, child: Text(item.label)),
        ],
      ),
    );
  }
}

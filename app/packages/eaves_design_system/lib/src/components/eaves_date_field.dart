import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/components/eaves_field_label.dart';
import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Campo de data com seletor nativo (formato dd/MM/aaaa).
class EavesDateField extends FormField<DateTime> {
  /// Cria um campo de data.
  EavesDateField({
    required String label,
    required DateTime firstDate,
    required DateTime lastDate,
    super.initialValue,
    ValueChanged<DateTime>? onChanged,
    super.validator,
    String hint = 'dd/mm/aaaa',
    super.key,
  }) : super(
         autovalidateMode: AutovalidateMode.onUserInteraction,
         builder: (state) {
           final context = state.context;
           final value = state.value;
           Future<void> pick() async {
             final picked = await showDatePicker(
               context: context,
               initialDate: value ?? lastDate,
               firstDate: firstDate,
               lastDate: lastDate,
               initialEntryMode: DatePickerEntryMode.calendar,
               helpText: label,
               cancelText: 'Cancelar',
               confirmText: 'Confirmar',
             );
             if (picked != null) {
               state.didChange(picked);
               onChanged?.call(picked);
             }
           }

           return EavesFieldLabel(
             label: label,
             child: Semantics(
               button: true,
               label: label,
               child: InkWell(
                 onTap: pick,
                 borderRadius: const BorderRadius.all(Radius.circular(12)),
                 child: InputDecorator(
                   isEmpty: value == null,
                   decoration: EavesFieldStyle.decoration(
                     hint: hint,
                     leadingIcon: Icons.calendar_today_outlined,
                   ).copyWith(errorText: state.errorText),
                   child: Text(
                     value == null ? '' : DateFormat('dd/MM/yyyy', 'pt_BR').format(value),
                     style: EavesTextVariant.body.style.copyWith(color: EavesColors.inkStrong),
                   ),
                 ),
               ),
             ),
           );
         },
       );
}

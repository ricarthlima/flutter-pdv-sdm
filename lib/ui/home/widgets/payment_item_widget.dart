import 'package:brasil_fields/brasil_fields.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PaymentItemWidget extends StatelessWidget {
  final TextEditingController controller;
  final bool checkboxValue;
  final String title;
  final int? initialValue;
  final Function(double? value) onChangeField;
  final Function(int value)? onPortionField;

  const PaymentItemWidget({
    super.key,
    required this.controller,
    required this.checkboxValue,
    required this.title,
    this.initialValue,
    required this.onChangeField,
    this.onPortionField,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Checkbox(value: checkboxValue, onChanged: (value) {}),
        Expanded(
          flex: 4,
          child: Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Text(title),
          ),
        ),
        Flexible(
          flex: 6,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 8,
            children: [
              if (onPortionField != null)
                DropdownMenuFormField<int>(
                  initialSelection: initialValue,
                  dropdownMenuEntries: [
                    for (int i = 1; i < 16; i++)
                      DropdownMenuEntry(value: i, label: i.toString()),
                  ],
                  onSelected: (value) {
                    if (value != null) {
                      onPortionField!(value);
                    }
                  },
                ),
              Flexible(
                child: TextFormField(
                  controller: controller,
                  decoration: InputDecoration(
                    labelText: 'Valor (R\$)',
                    hintText: 'Digite o valor',
                    prefixIcon: Icon(Icons.monetization_on),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    // Permite apenas dígitos
                    FilteringTextInputFormatter.digitsOnly,
                    // Formata os dígitos como R$ 0.000,00 enquanto digita
                    CentavosInputFormatter(),
                  ],
                  validator: (value) {
                    // if (value == null || value.isEmpty || value == 'R\$ 0,00') {
                    //   return 'Por favor, insira um valor válido.';
                    // }
                    return null;
                  },
                  onChanged: (value) {
                    onChangeField(
                      (value == "")
                          ? null
                          : UtilBrasilFields.converterMoedaParaDouble(value),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

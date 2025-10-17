import 'package:brasil_fields/brasil_fields.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../_core/helpers/calculate_total.dart';
import '../../../models/order.dart';
import '../../../providers/main_provider.dart';
import '../../_core/app_colors.dart';

void showDeleteOrderDialog(BuildContext context, OrderModel orderModel) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        title: Text("ATENÇÃO!", style: TextStyle(color: AppColors.textDark)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            Text(
              "Deseja remover o pedido de ${orderModel.personClient.name.split(' ').first}\nno valor de ${UtilBrasilFields.obterReal(calculateTotal(orderModel.payment))}?",
            ),
            Text(
              "ESSA AÇÃO É IRREVERSÍVEL",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<MainProvider>().deleteOrder(orderModel);
              Navigator.pop(context);
            },
            child: Text("REMOVER"),
          ),
        ],
      );
    },
  );
}

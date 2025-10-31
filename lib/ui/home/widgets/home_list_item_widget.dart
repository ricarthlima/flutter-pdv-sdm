import 'package:brasil_fields/brasil_fields.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../_core/helpers/calculate_total.dart';
import '../../../_core/helpers/detail_types.dart';
import '../../../models/order.dart';
import '../../../models/order_item.dart';
import '../../../providers/main_provider.dart';
import '../../_core/app_colors.dart';
import '../../_core/dialogs/obs_dialog.dart';
import '../../_core/helpers/print_pdf.dart';
import '../../_core/snackbars.dart';
import '../dialogs/show_delete_order_dialog.dart';
import '../dialogs/upinsert_order_dialog.dart';

class HomeListItemWidget extends StatelessWidget {
  const HomeListItemWidget({super.key, required this.orderModel});

  final OrderModel orderModel;

  @override
  Widget build(BuildContext context) {
    final mainProvider = context.read<MainProvider>();

    return ListTile(
      onTap: () {
        showUpinsertOrderDialog(context, editModel: orderModel);
      },
      title: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Row(
            spacing: 8,
            children: [
              if (orderModel.isUrgent)
                Text(
                  "[URGENTE]",
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              Text(
                "Pedido de ${orderModel.personClient.name} (${UtilBrasilFields.obterReal(calculateTotal(orderModel.payment))})",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          for (OrderItem item in orderModel.listItems)
            Text(
              "  - ${item.amount} x ${mainProvider.getProductDetail(detail: item.item, type: DetailTypes.item, storageVersion: orderModel.storageVersion)!.name} ${mainProvider.getProductDetail(detail: item.material, type: DetailTypes.material, storageVersion: orderModel.storageVersion)!.name} ${mainProvider.getProductDetail(detail: item.materialColor, type: DetailTypes.materialColor, storageVersion: orderModel.storageVersion)!.name} | ${mainProvider.getProductDetail(detail: item.accessory, type: DetailTypes.accessory, storageVersion: orderModel.storageVersion)!.name}",
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.textDark),
            ),
          SizedBox(),
        ],
      ),
      subtitle: SelectableText(
        "Última edição: ${DateFormat("d 'de' MMMM 'de' yyyy 'às' HH:mm", "pt_BR").format(orderModel.updatedAt)} | ID: ${orderModel.id.substring(0, 6).toUpperCase()} | Versão da base de dados: ${orderModel.storageVersion}",
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: () {
              String obs = mainProvider.formatOrderText(orderModel);
              showObsDialog(context: context, obs: obs);
            },
            tooltip: "Copiar texto",
            iconSize: 36,
            icon: Icon(Icons.copy),
          ),
          IconButton(
            onPressed: () {
              printOrderSlip(orderModel, mainProvider);
              showWipSnackbar(context,
                  message: "Funcionalidade em desenvolvimento.");
            },
            tooltip: "Imprimir nota",
            iconSize: 36,
            icon: Icon(Icons.print),
          ),
          IconButton(
            onPressed: () {
              showUpinsertOrderDialog(context, editModel: orderModel);
            },
            tooltip: "Editar",
            iconSize: 36,
            icon: Icon(Icons.edit, color: Colors.deepOrange),
          ),
          IconButton(
            onPressed: () {
              onRemove(context);
            },
            tooltip: "Remover",
            iconSize: 36,
            icon: Icon(Icons.delete, color: Colors.red),
          ),
        ],
      ),
    );
  }

  void onRemove(BuildContext context) {
    showDeleteOrderDialog(context, orderModel);
  }
}

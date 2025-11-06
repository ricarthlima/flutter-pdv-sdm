import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../../../models/address.dart';
import '../../../models/enums/deliver_type.dart';
import '../../../models/order.dart';
import '../../../models/order_item.dart';
import '../../../models/payment.dart';
import '../../../models/person_client.dart';
import '../../../providers/main_provider.dart';
import '../../_core/app_colors.dart';
import '../../_core/dialogs/pick_datetime_dialog.dart';
import '../../_core/dimensions.dart';
import '../../_core/widgets/named_widget.dart';
import '../widgets/address_form_fields.dart';
import 'search_add_person_dialog.dart';
import 'upinsert_item_dialog.dart';

Future<void> showUpinsertOrderDialog(
  BuildContext context, {
  OrderModel? editModel,
}) {
  return showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(side: BorderSide.none),
        child: _AddOrderDialog(editModel: editModel),
      );
    },
  );
}

class _AddOrderDialog extends StatefulWidget {
  final OrderModel? editModel;
  const _AddOrderDialog({this.editModel});

  @override
  State<_AddOrderDialog> createState() => __AddOrderDialogState();
}

class __AddOrderDialogState extends State<_AddOrderDialog> {
  bool isShowingMoreDetails = false;

  PersonClient? personClient;

  OrderModel orderModel = OrderModel(
    id: Uuid().v1(),
    isPackage: false,
    isPayed: false,
    isUrgent: false,
    personClient: PersonClient(
      cpf: '',
      name: '',
      phone: [],
      email: '',
      address: Address(
        address: '',
        number: '',
        complement: '',
        neighbor: '',
        city: '',
        state: '',
        cep: '',
      ),
    ),
    orderDate: DateTime.now(),
    arrivalDate: DateTime.now(),
    deliverType: DeliverType.withdrawal,
    isSameAddress: true,
    listItems: [],
    payment: Payment(),
    storageVersion: 0,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
    obs: "",
  );

  ScrollController scrollController = ScrollController();

  final _clientController = TextEditingController();

  final _cashController = TextEditingController();
  final _pixController = TextEditingController();
  final _debitController = TextEditingController();
  final _creditController = TextEditingController();
  final _linkController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  final _addressFormKey = GlobalKey<FormState>();
  final _cepController = TextEditingController();
  final _addressController = TextEditingController();
  final _numberController = TextEditingController();
  final _complementController = TextEditingController();
  final _neighborController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();

  final _obsController = TextEditingController();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.editModel != null) {
        isShowingMoreDetails = true;
        orderModel = widget.editModel!.copyWith();
        personClient = widget.editModel!.personClient;

        _clientController.text = widget.editModel!.personClient.name;
        _cashController.text = doubleToString(widget.editModel!.payment.cash);
        _pixController.text = doubleToString(widget.editModel!.payment.pix);
        _debitController.text = doubleToString(widget.editModel!.payment.debit);
        _creditController.text = doubleToString(
          widget.editModel!.payment.creditValue,
        );
        _linkController.text = doubleToString(
          widget.editModel!.payment.linkValue,
        );
        if (widget.editModel!.deliverAddress != null) {
          _addressController.text = widget.editModel!.deliverAddress!.address;
          _cepController.text = widget.editModel!.deliverAddress!.cep;
          _numberController.text = widget.editModel!.deliverAddress!.number;
          _complementController.text =
              widget.editModel!.deliverAddress!.complement;
          _neighborController.text = widget.editModel!.deliverAddress!.neighbor;
          _cityController.text = widget.editModel!.deliverAddress!.city;
          _stateController.text = widget.editModel!.deliverAddress!.state;
        }

        orderModel.storageVersion = widget.editModel!.storageVersion;

        _obsController.text = widget.editModel!.obs;
        setState(() {});
      } else {
        orderModel.storageVersion = context.read<MainProvider>().currentVersion;
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final mainProvider = context.watch<MainProvider>();
    return SizedBox(
      width: min(700, width(context)),
      height: height(context),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.editModel != null ? "Editando item" : "Novo pedido",
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Form(
                  key: _formKey,
                  child: Scrollbar(
                    controller: scrollController,
                    thumbVisibility: true,
                    child: SingleChildScrollView(
                      controller: scrollController,
                      padding: EdgeInsets.only(right: 16),
                      child: Column(
                        spacing: 16,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (widget.editModel != null)
                            SelectableText.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: "ID do registro: ",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(text: widget.editModel!.id),
                                  TextSpan(text: ' | '),
                                  TextSpan(
                                    text: "Versão da base de dados: ",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(
                                      text: widget.editModel!.storageVersion
                                          .toString()),
                                ],
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(color: AppColors.textDark),
                              ),
                              textAlign: TextAlign.start,
                            ),
                          CheckboxListTile(
                            value: orderModel.isUrgent,
                            title: Text(
                              "URGENTE",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            onChanged: (value) {
                              setState(() {
                                orderModel.isUrgent = !orderModel.isUrgent;
                              });
                            },
                          ),
                          Text(
                            "Cliente",
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Flexible(
                                child: TextFormField(
                                  controller: _clientController,
                                  decoration: InputDecoration(
                                    label: Text("Insira o nome"),
                                    helper: Text(
                                        "Insira um nome OU cadastre clicando no '+'."),
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Escolha a pessoa cliente";
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              IconButton(
                                onPressed: () async {
                                  PersonClient? result =
                                      await showSearchAddPersonDialog(
                                    context,
                                    personEdit: personClient,
                                  );
                                  if (result != null) {
                                    personClient = result;
                                    _clientController.text =
                                        personClient?.name ?? '';
                                    setState(() {});
                                  }
                                },
                                iconSize: 50,
                                tooltip: "Cadastrar",
                                icon: Icon(Icons.add),
                              ),
                            ],
                          ),
                          Text(
                            "Itens",
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          Column(
                            children: List.generate(
                              orderModel.listItems.length,
                              (index) {
                                OrderItem item = orderModel.listItems[index];
                                return Container(
                                  padding: EdgeInsets.all(4),
                                  color: (index % 2 == 0)
                                      ? AppColors.main.withAlpha(15)
                                      : null,
                                  child: ListTile(
                                    title: Row(
                                      spacing: 8,
                                      children: [
                                        DropdownMenu<int>(
                                          controller: TextEditingController(
                                            text: item.amount.toString(),
                                          ),
                                          dropdownMenuEntries: [
                                            for (int i = 1; i < 20; i++)
                                              DropdownMenuEntry(
                                                value: i,
                                                label: "$i",
                                              ),
                                          ],
                                          onSelected: (value) {
                                            editAmountItem(item, value);
                                          },
                                        ),
                                        Text(" x "),
                                        Flexible(
                                            child: MarkdownBody(
                                          data:
                                              mainProvider.orderItemToMarkdown(
                                                  item,
                                                  orderModel.storageVersion),
                                          styleSheet: MarkdownStyleSheet(
                                            p: TextStyle(
                                              fontSize: 14,
                                              height: 1,
                                            ),
                                          ),
                                        )),
                                      ],
                                    ),
                                    trailing: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          onPressed: () {
                                            editItem(item);
                                          },
                                          icon: Icon(
                                            Icons.edit,
                                            color: Colors.deepOrange,
                                          ),
                                        ),
                                        IconButton(
                                          onPressed: () {
                                            deleteItem(item);
                                          },
                                          icon: Icon(
                                            Icons.delete,
                                            color: Colors.red,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          OutlinedButton.icon(
                            onPressed: () async {
                              addItem();
                            },
                            label: Text(
                              "Adicionar item",
                              style: TextStyle(fontSize: 24),
                            ),
                            icon: Icon(
                              Icons.add,
                              size: 40,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Mais detalhes",
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    isShowingMoreDetails =
                                        !isShowingMoreDetails;
                                  });
                                },
                                iconSize: 50,
                                icon: Icon(
                                  !isShowingMoreDetails
                                      ? Icons.expand_more
                                      : Icons.expand_less,
                                ),
                              )
                            ],
                          ),
                          AnimatedSize(
                            duration: Duration(milliseconds: 333),
                            child: (!isShowingMoreDetails)
                                ? SizedBox()
                                : Column(
                                    spacing: 16,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Text(
                                        "Entrega",
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall,
                                      ),
                                      NamedWidget(
                                        title: "Data da compra",
                                        child: Row(
                                          children: [
                                            Flexible(
                                              child: TextFormField(
                                                readOnly: true,
                                                controller:
                                                    TextEditingController(
                                                  text: DateFormat(
                                                    'dd/MM/yyyy (EEEE)',
                                                    'pt_BR',
                                                  ).format(
                                                      orderModel.orderDate),
                                                ),
                                              ),
                                            ),
                                            IconButton(
                                              onPressed: () async {
                                                DateTime? result =
                                                    await showDateTimePickDialog(
                                                  context: context,
                                                  pickTime: false,
                                                );
                                                if (result != null) {
                                                  setState(() {
                                                    orderModel.orderDate =
                                                        result;
                                                  });
                                                }
                                              },
                                              iconSize: 50,
                                              icon: Icon(Icons.calendar_month),
                                            ),
                                          ],
                                        ),
                                      ),
                                      NamedWidget(
                                        title: "Data que chega na loja",
                                        child: Row(
                                          children: [
                                            Flexible(
                                              child: TextFormField(
                                                readOnly: true,
                                                controller:
                                                    TextEditingController(
                                                  text: DateFormat(
                                                    'dd/MM/yyyy (EEEE)',
                                                    'pt_BR',
                                                  ).format(
                                                      orderModel.arrivalDate),
                                                ),
                                              ),
                                            ),
                                            IconButton(
                                              onPressed: () async {
                                                DateTime? result =
                                                    await showDateTimePickDialog(
                                                  context: context,
                                                  pickTime: false,
                                                );
                                                if (result != null) {
                                                  setState(() {
                                                    orderModel.arrivalDate =
                                                        result;
                                                  });
                                                }
                                              },
                                              iconSize: 50,
                                              icon: Icon(Icons.calendar_month),
                                            ),
                                          ],
                                        ),
                                      ),
                                      NamedWidget(
                                        title: "Tipo da entrega",
                                        child: RadioGroup<DeliverType>(
                                          groupValue: orderModel.deliverType,
                                          onChanged: (value) {
                                            setState(() {
                                              orderModel.deliverType = value ??
                                                  DeliverType.withdrawal;
                                            });
                                          },
                                          child: Row(
                                            children: [
                                              Flexible(
                                                child: RadioListTile(
                                                  value: DeliverType.withdrawal,
                                                  title: Text(
                                                      "Cliente retira na loja"),
                                                ),
                                              ),
                                              Flexible(
                                                child: RadioListTile(
                                                  value: DeliverType.correios,
                                                  title: Text("Correios"),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      NamedWidget(
                                        title: "Endereço de entrega",
                                        child: Column(
                                          spacing: 16,
                                          children: [
                                            CheckboxListTile(
                                              value: orderModel.isSameAddress,
                                              title: Text("Mesmo do cliente"),
                                              onChanged: (value) {
                                                setState(() {
                                                  orderModel.isSameAddress =
                                                      !orderModel.isSameAddress;
                                                });
                                              },
                                            ),
                                            if (!orderModel.isSameAddress)
                                              AddressFormFields(
                                                formKey: _addressFormKey,
                                                addressController:
                                                    _addressController,
                                                cepController: _cepController,
                                                cityController: _cityController,
                                                complementController:
                                                    _complementController,
                                                neighborController:
                                                    _neighborController,
                                                numberController:
                                                    _numberController,
                                                stateController:
                                                    _stateController,
                                              ),
                                          ],
                                        ),
                                      ),
                                      // Text(
                                      //   "Pagamento",
                                      //   style: Theme.of(context)
                                      //       .textTheme
                                      //       .titleSmall,
                                      // ),
                                      // PaymentItemWidget(
                                      //   controller: _cashController,
                                      //   checkboxValue:
                                      //       orderModel.payment.cash != null,
                                      //   title: "Dinheiro",
                                      //   onChangeField: (value) {
                                      //     setState(() {
                                      //       orderModel.payment.cash = value;
                                      //     });
                                      //   },
                                      // ),
                                      // PaymentItemWidget(
                                      //   controller: _pixController,
                                      //   checkboxValue:
                                      //       orderModel.payment.pix != null,
                                      //   title: "PIX",
                                      //   onChangeField: (value) {
                                      //     setState(() {
                                      //       orderModel.payment.pix = value;
                                      //     });
                                      //   },
                                      // ),
                                      // PaymentItemWidget(
                                      //   controller: _debitController,
                                      //   checkboxValue:
                                      //       orderModel.payment.debit != null,
                                      //   title: "Débito",
                                      //   onChangeField: (value) {
                                      //     setState(() {
                                      //       orderModel.payment.debit = value;
                                      //     });
                                      //   },
                                      // ),
                                      // PaymentItemWidget(
                                      //   controller: _creditController,
                                      //   checkboxValue:
                                      //       orderModel.payment.creditValue !=
                                      //           null,
                                      //   title: "Crédito",
                                      //   initialValue: widget
                                      //       .editModel?.payment.creditPortions,
                                      //   onPortionField: (value) {
                                      //     setState(() {
                                      //       orderModel.payment.creditPortions =
                                      //           value;
                                      //     });
                                      //   },
                                      //   onChangeField: (value) {
                                      //     setState(() {
                                      //       orderModel.payment.creditValue =
                                      //           value;
                                      //     });
                                      //   },
                                      // ),
                                      // PaymentItemWidget(
                                      //   controller: _linkController,
                                      //   checkboxValue:
                                      //       orderModel.payment.linkValue !=
                                      //           null,
                                      //   title: "Link",
                                      //   initialValue: widget
                                      //       .editModel?.payment.linkPortions,
                                      //   onPortionField: (value) {
                                      //     setState(() {
                                      //       orderModel.payment.linkPortions =
                                      //           value;
                                      //     });
                                      //   },
                                      //   onChangeField: (value) {
                                      //     setState(() {
                                      //       orderModel.payment.linkValue =
                                      //           value;
                                      //     });
                                      //   },
                                      // ),
                                      // Text(
                                      //   "Total: ${UtilBrasilFields.obterReal(calculateTotal(orderModel.payment))}",
                                      //   textAlign: TextAlign.end,
                                      //   style: Theme.of(context)
                                      //       .textTheme
                                      //       .titleSmall,
                                      // ),
                                      // Divider(),
                                      Text(
                                        "Outros",
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall,
                                      ),
                                      Row(
                                        children: [
                                          Flexible(
                                            child: CheckboxListTile(
                                              value: orderModel.isPackage,
                                              title: Text("ENCOMENDA"),
                                              onChanged: (value) {
                                                setState(() {
                                                  orderModel.isPackage =
                                                      !orderModel.isPackage;
                                                });
                                              },
                                            ),
                                          ),
                                          Flexible(
                                            child: CheckboxListTile(
                                              value: orderModel.isPayed,
                                              title: Text("PAGO"),
                                              onChanged: (value) {
                                                setState(() {
                                                  orderModel.isPayed =
                                                      !orderModel.isPayed;
                                                });
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                      TextFormField(
                                        controller: _obsController,
                                        maxLines: 6,
                                        decoration: InputDecoration(
                                          label: Text("Observações do pedido"),
                                        ),
                                        onChanged: (value) {
                                          orderModel.obs = value;
                                        },
                                      )
                                    ],
                                  ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 16),
                  Divider(),
                  ElevatedButton.icon(
                    onPressed: () {
                      onSave();
                    },
                    icon: Icon(Icons.save),
                    label: Text("Salvar"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void onSave() async {
    final mainProvider = context.read<MainProvider>();

    bool addressValidate = true;
    if (_addressFormKey.currentState != null) {
      addressValidate = _addressFormKey.currentState!.validate();
    }

    if (_formKey.currentState!.validate() && addressValidate) {
      personClient ??= PersonClient(
        cpf: "",
        name: _clientController.text,
        phone: [""],
        email: "",
        address: Address(
          address: "",
          number: "",
          complement: "",
          neighbor: "",
          city: "",
          state: "",
          cep: "",
        ),
      );

      mainProvider.saveOrder(
        orderModel.copyWith(
          personClient: personClient,
          updatedAt: DateTime.now(),
        ),
      );

      Navigator.pop(context);
    }
  }

  void addItem() async {
    OrderItem? item = await showUpinsertItemDialog(
      context,
      storageVersion: orderModel.storageVersion,
    );
    if (item != null) {
      setState(() {
        orderModel.listItems.add(item);
      });
    }
  }

  void deleteItem(OrderItem item) {
    setState(() {
      orderModel.listItems.removeWhere((e) => e.id == item.id);
    });
  }

  void editItem(OrderItem item) async {
    OrderItem? editedItem = await showUpinsertItemDialog(
      context,
      editModel: item,
      storageVersion: orderModel.storageVersion,
    );
    if (editedItem != null) {
      setState(() {
        int index = orderModel.listItems.indexWhere((e) => e.id == item.id);
        if (index != -1) {
          orderModel.listItems[index] = editedItem;
        }
      });
    }
  }

  void editAmountItem(OrderItem item, int? value) {
    if (value == null) return;
    int index = orderModel.listItems.indexWhere((e) => e.id == item.id);
    if (index == -1) return;

    setState(() {
      orderModel.listItems[index].amount = value;
    });
  }

  String doubleToString(double? value) {
    if (value == null) return '';
    return value.toString();
  }
}

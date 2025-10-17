import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../../../_core/helpers/detail_types.dart';
import '../../../data/storage_data.dart';
import '../../../models/order_detail.dart';
import '../../../models/order_item.dart';
import '../../../models/product_detail.dart';
import '../../../providers/main_provider.dart';
import '../../_core/app_colors.dart';
import '../../_core/dimensions.dart';
import 'select_product_detail_dialog.dart';
import 'widgets/product_detail_select_item.dart';

Future<OrderItem?> showUpinsertItemDialog(
  BuildContext context, {
  OrderItem? editModel,
}) {
  return showDialog<OrderItem?>(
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
  final OrderItem? editModel;
  const _AddOrderDialog({this.editModel});

  @override
  State<_AddOrderDialog> createState() => __AddOrderDialogState();
}

class __AddOrderDialogState extends State<_AddOrderDialog> {
  ProductDetail? selectedItem;
  ProductDetail? selectedMaterial;
  ProductDetail? selectedMaterialColor;
  ProductDetail? selectedTexture;
  ProductDetail? selectedPocket;
  ProductDetail? selectedDetail;
  ProductDetail? selectedBand;
  ProductDetail? selectedBandColor;
  ProductDetail? selectedAccessory;

  TextEditingController itemObsController = TextEditingController();
  TextEditingController materialObsController = TextEditingController();
  TextEditingController materialColorObsController = TextEditingController();
  TextEditingController textureObsController = TextEditingController();
  TextEditingController pocketObsController = TextEditingController();
  TextEditingController detailObsController = TextEditingController();
  TextEditingController bandObsController = TextEditingController();
  TextEditingController bandColorObsController = TextEditingController();
  TextEditingController accessoryObsController = TextEditingController();

  TextEditingController nameEmbroideredController = TextEditingController();
  TextEditingController obsController = TextEditingController();

  bool isCursiveLetter = false;
  bool isInitialFramed = false;

  ScrollController scrollController = ScrollController();

  bool showItemError = false;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final mc = context.read<MainProvider>();

      if (widget.editModel != null) {
        OrderItem edit = widget.editModel!;

        selectedItem = mc.getProductDetail(
          detail: edit.item,
          type: DetailTypes.item,
        );
        itemObsController.text = edit.item.obs;

        selectedMaterial = mc.getProductDetail(
          detail: edit.material,
          type: DetailTypes.material,
        );
        materialObsController.text = edit.material.obs;

        selectedMaterialColor = mc.getProductDetail(
          detail: edit.materialColor,
          type: DetailTypes.materialColor,
        );
        materialColorObsController.text = edit.materialColor.obs;

        selectedTexture = mc.getProductDetail(
          detail: edit.texture,
          type: DetailTypes.texture,
        );
        textureObsController.text = edit.texture.obs;

        selectedPocket = mc.getProductDetail(
          detail: edit.pocket,
          type: DetailTypes.pocket,
        );
        pocketObsController.text = edit.pocket.obs;

        selectedDetail = mc.getProductDetail(
          detail: edit.detail,
          type: DetailTypes.detail,
        );
        detailObsController.text = edit.detail.obs;

        selectedBand = mc.getProductDetail(
          detail: edit.band,
          type: DetailTypes.band,
        );
        bandObsController.text = edit.band.obs;

        selectedBandColor = mc.getProductDetail(
          detail: edit.bandColor,
          type: DetailTypes.bandColor,
        );
        bandColorObsController.text = edit.bandColor.obs;

        selectedAccessory = mc.getProductDetail(
          detail: edit.accessory,
          type: DetailTypes.accessory,
        );
        accessoryObsController.text = edit.accessory.obs;

        nameEmbroideredController.text = edit.nameEmbroidered;
        obsController.text = edit.obs;

        isCursiveLetter = edit.isCursiveLetter;
        isInitialFramed = edit.isInitialFramed;

        setState(() {});
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final mainController = context.watch<MainProvider>();
    Storage data = mainController.storage;

    return SizedBox(
      width: min(650, width(context)),
      height: height(context),
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.editModel != null ? "Editando item" : "Novo item"),
          centerTitle: true,
        ),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Form(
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
                                ],
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(color: AppColors.textDark),
                              ),
                              textAlign: TextAlign.start,
                            ),
                          ProductDetailSelectItem(
                            title: "Item",
                            value: selectedItem,
                            obsController: itemObsController,
                            onSearchPressed: () {
                              onSelectItem(data);
                            },
                          ),
                          ProductDetailSelectItem(
                            title: "Material",
                            value: selectedMaterial,
                            obsController: materialObsController,
                            onSearchPressed: () {
                              onSelectMaterial(data);
                            },
                          ),
                          ProductDetailSelectItem(
                            title: "Cor do material",
                            value: selectedMaterialColor,
                            obsController: materialColorObsController,
                            onSearchPressed: () {
                              onSelectMaterialColor(data);
                            },
                          ),
                          ProductDetailSelectItem(
                            title: "Textura",
                            value: selectedTexture,
                            obsController: textureObsController,
                            onSearchPressed: () {
                              onSelectTexture(data);
                            },
                          ),
                          ProductDetailSelectItem(
                            title: "Bolsos",
                            value: selectedPocket,
                            obsController: pocketObsController,
                            onSearchPressed: () {
                              onSelectPocket(data);
                            },
                          ),
                          ProductDetailSelectItem(
                            title: "Detalhes",
                            value: selectedDetail,
                            obsController: detailObsController,
                            onSearchPressed: () {
                              onSelectDetail(data);
                            },
                          ),
                          ProductDetailSelectItem(
                            title: "Faixa",
                            value: selectedBand,
                            obsController: bandObsController,
                            onSearchPressed: () {
                              onSelectBand(data);
                            },
                          ),
                          ProductDetailSelectItem(
                            title: "Cor da Faixa",
                            value: selectedBandColor,
                            obsController: bandColorObsController,
                            onSearchPressed: () {
                              onSelectBandColor(data);
                            },
                          ),
                          ProductDetailSelectItem(
                            title: "Acessório",
                            value: selectedAccessory,
                            obsController: accessoryObsController,
                            onSearchPressed: () {
                              onSelectAccessory(data);
                            },
                          ),
                          TextFormField(
                            controller: nameEmbroideredController,
                            style: Theme.of(context).textTheme.titleLarge,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              label: Text("Nome no bordado"),
                            ),
                          ),
                          RadioGroup(
                            groupValue: isCursiveLetter,
                            onChanged: (value) {
                              setState(() {
                                isCursiveLetter = value ?? false;
                              });
                            },
                            child: Row(
                              children: [
                                Flexible(
                                  child: RadioListTile(
                                    value: false,
                                    title: Text("Letra de FORMA"),
                                  ),
                                ),
                                Flexible(
                                  child: RadioListTile(
                                    value: true,
                                    title: Text("Letra CURSIVA"),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          RadioGroup<bool>(
                            groupValue: isInitialFramed,
                            onChanged: (value) {
                              setState(() {
                                isInitialFramed = value ?? false;
                              });
                            },
                            child: Row(
                              children: [
                                Flexible(
                                  child: RadioListTile(
                                    value: false,
                                    title: Text("Inicial SEM moldura"),
                                  ),
                                ),
                                Flexible(
                                  child: RadioListTile(
                                    value: true,
                                    title: Text("Inicial COM moldura"),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          TextFormField(
                            controller: obsController,
                            maxLines: 5,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              label: Text("Observações"),
                            ),
                          ),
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
                  if (showItemError)
                    Text(
                      "Adicione o item",
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(color: Colors.red[900]),
                    ),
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

  Future<void> onSelectItem(Storage data) async {
    selectedItem = await showProductDetailDialog(
      context,
      "item",
      data.listItems,
    );
    setState(() {
      showItemError = false;
    });
  }

  Future<void> onSelectMaterial(Storage data) async {
    selectedMaterial = await showProductDetailDialog(
      context,
      "material",
      data.listMaterials,
    );
    setState(() {});
  }

  Future<void> onSelectMaterialColor(Storage data) async {
    selectedMaterialColor = await showProductDetailDialog(
      context,
      "cor do material",
      data.listMaterialColors,
    );

    setState(() {});
  }

  Future<void> onSelectTexture(Storage data) async {
    selectedTexture = await showProductDetailDialog(
      context,
      "textura",
      data.listTextures,
    );

    setState(() {});
  }

  Future<void> onSelectPocket(Storage data) async {
    selectedPocket = await showProductDetailDialog(
      context,
      "bolso",
      data.listPockets,
    );

    setState(() {});
  }

  Future<void> onSelectDetail(Storage data) async {
    selectedDetail = await showProductDetailDialog(
      context,
      "detalhe",
      data.listDetails,
    );

    setState(() {});
  }

  Future<void> onSelectBand(Storage data) async {
    selectedBand = await showProductDetailDialog(
      context,
      "faixa",
      data.listBands,
    );

    setState(() {});
  }

  Future<void> onSelectBandColor(Storage data) async {
    selectedBandColor = await showProductDetailDialog(
      context,
      "cor da faixa",
      data.listBandColors,
    );

    setState(() {});
  }

  Future<void> onSelectAccessory(Storage data) async {
    selectedAccessory = await showProductDetailDialog(
      context,
      "acessório",
      data.listAccessories,
    );

    setState(() {});
  }

  void onSave({OrderItem? editModel}) async {
    if (selectedItem == null) {
      setState(() {
        showItemError = true;
      });
      return;
    }

    OrderItem orderItem = OrderItem(
      id: Uuid().v1(),
      amount: 1,
      item: OrderDetail(id: selectedItem?.id, obs: itemObsController.text),
      material: OrderDetail(
        id: selectedMaterial?.id,
        obs: materialObsController.text,
      ),
      materialColor: OrderDetail(
        id: selectedMaterialColor?.id,
        obs: materialColorObsController.text,
      ),
      texture: OrderDetail(
        id: selectedTexture?.id,
        obs: materialColorObsController.text,
      ),
      pocket: OrderDetail(
        id: selectedPocket?.id,
        obs: pocketObsController.text,
      ),
      detail: OrderDetail(
        id: selectedDetail?.id,
        obs: detailObsController.text,
      ),
      band: OrderDetail(id: selectedBand?.id, obs: bandObsController.text),
      bandColor: OrderDetail(
        id: selectedBandColor?.id,
        obs: bandColorObsController.text,
      ),
      accessory: OrderDetail(
        id: selectedAccessory?.id,
        obs: accessoryObsController.text,
      ),
      nameEmbroidered: nameEmbroideredController.text,
      isCursiveLetter: isCursiveLetter,
      isInitialFramed: isInitialFramed,
      obs: obsController.text,
    );

    if (widget.editModel != null) {
      orderItem.id = widget.editModel!.id;
      orderItem.amount = widget.editModel!.amount;
    }

    Navigator.pop(context, orderItem);
  }
}

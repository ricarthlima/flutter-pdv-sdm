import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_lilibaby/models/enums/frame_type.dart';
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
  int? storageVersion,
}) {
  return showDialog<OrderItem?>(
    context: context,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(side: BorderSide.none),
        child: _AddOrderDialog(
          editModel: editModel,
          storageVersion: storageVersion ?? 0,
        ),
      );
    },
  );
}

class _AddOrderDialog extends StatefulWidget {
  final OrderItem? editModel;
  final int storageVersion;
  const _AddOrderDialog({this.editModel, required this.storageVersion});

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

  TextEditingController initialsEmbroideredController = TextEditingController();
  TextEditingController nameEmbroideredController = TextEditingController();
  TextEditingController obsController = TextEditingController();

  bool isSuperimposed = false;
  bool isCursiveLetter = false;
  FrameType frameType = FrameType.noFrame;

  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final mc = context.read<MainProvider>();

      if (widget.editModel != null) {
        OrderItem edit = widget.editModel!;

        selectedItem = mc.getProductDetail(
          detail: edit.item,
          type: DetailTypes.item,
          storageVersion: widget.storageVersion,
        );
        itemObsController.text = edit.item.obs;

        selectedMaterial = mc.getProductDetail(
          detail: edit.material,
          type: DetailTypes.material,
          storageVersion: widget.storageVersion,
        );
        materialObsController.text = edit.material.obs;

        selectedMaterialColor = mc.getProductDetail(
          detail: edit.materialColor,
          type: DetailTypes.materialColor,
          storageVersion: widget.storageVersion,
        );
        materialColorObsController.text = edit.materialColor.obs;

        selectedTexture = mc.getProductDetail(
          detail: edit.texture,
          type: DetailTypes.texture,
          storageVersion: widget.storageVersion,
        );
        textureObsController.text = edit.texture.obs;

        selectedPocket = mc.getProductDetail(
          detail: edit.pocket,
          type: DetailTypes.pocket,
          storageVersion: widget.storageVersion,
        );
        pocketObsController.text = edit.pocket.obs;

        selectedDetail = mc.getProductDetail(
          detail: edit.detail,
          type: DetailTypes.detail,
          storageVersion: widget.storageVersion,
        );
        detailObsController.text = edit.detail.obs;

        selectedBand = mc.getProductDetail(
          detail: edit.band,
          type: DetailTypes.band,
          storageVersion: widget.storageVersion,
        );
        bandObsController.text = edit.band.obs;

        selectedBandColor = mc.getProductDetail(
          detail: edit.bandColor,
          type: DetailTypes.bandColor,
          storageVersion: widget.storageVersion,
        );
        bandColorObsController.text = edit.bandColor.obs;

        selectedAccessory = mc.getProductDetail(
          detail: edit.accessory,
          type: DetailTypes.accessory,
          storageVersion: widget.storageVersion,
        );
        accessoryObsController.text = edit.accessory.obs;

        initialsEmbroideredController.text = edit.initialsEmbroidered;
        nameEmbroideredController.text = edit.nameEmbroidered;
        obsController.text = edit.obs;

        isSuperimposed = edit.isSuperimposed;
        isCursiveLetter = edit.isCursiveLetter;
        frameType = edit.frameType;

        setState(() {});
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final mainController = context.watch<MainProvider>();
    Storage data = mainController.getStorageByVersion(widget.storageVersion);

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
                        spacing: 8,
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
                          Text("Versão da base de dados: ${data.version}"),
                          Text(
                            "Detalhes do item",
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          ProductDetailSelectItem(
                            title: "Item",
                            value: selectedItem,
                            obsController: itemObsController,
                            isMandatory: true,
                            onSearchPressed: () {
                              onSelectItem(data);
                            },
                          ),
                          ProductDetailSelectItem(
                            title: "Material",
                            value: selectedMaterial,
                            obsController: materialObsController,
                            isMandatory: true,
                            onSearchPressed: () {
                              onSelectMaterial(data);
                            },
                          ),
                          ProductDetailSelectItem(
                            title: "Cor do material",
                            value: selectedMaterialColor,
                            obsController: materialColorObsController,
                            isMandatory: true,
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
                            isMandatory: true,
                            onSearchPressed: () {
                              onSelectAccessory(data);
                            },
                          ),
                          Divider(),
                          Text(
                            "Detalhes do bordado",
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          Column(
                            spacing: 16,
                            children: [
                              TextFormField(
                                controller: initialsEmbroideredController,
                                style: Theme.of(context).textTheme.titleMedium,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(),
                                  prefixIcon: Icon(Icons.abc),
                                  label: Text("INICIAIS no bordado"),
                                ),
                              ),
                              TextFormField(
                                controller: nameEmbroideredController,
                                style: Theme.of(context).textTheme.titleMedium,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(),
                                  prefixIcon: Icon(Icons.abc),
                                  label: Text("NOME no bordado"),
                                ),
                              ),
                            ],
                          ),
                          CheckboxListTile(
                            value: isSuperimposed,
                            title: Text("SOBREPOSTO"),
                            onChanged: (value) {
                              setState(() {
                                isSuperimposed = !isSuperimposed;
                              });
                            },
                          ),
                          if (!isSuperimposed)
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
                          if (!isSuperimposed)
                            RadioGroup<FrameType>(
                              groupValue: frameType,
                              onChanged: (value) {
                                setState(() {
                                  frameType = value ?? FrameType.noFrame;
                                });
                              },
                              child: Row(
                                children: [
                                  Flexible(
                                    child: RadioListTile(
                                      value: FrameType.noFrame,
                                      title: Text("SEM MOLDURA"),
                                    ),
                                  ),
                                  Flexible(
                                    child: RadioListTile(
                                      value: FrameType.standard,
                                      title: Text("MOLDURA PADRÃO"),
                                    ),
                                  ),
                                  Flexible(
                                    child: RadioListTile(
                                      value: FrameType.foliage,
                                      title: Text("BRASÃO DE FOLHAGENS"),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          Divider(),
                          Text(
                            "Outros",
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          TextFormField(
                            controller: obsController,
                            maxLines: 5,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              label: Text("Observações do item"),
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
                  if (!(selectedItem != null &&
                      selectedMaterial != null &&
                      selectedMaterialColor != null &&
                      selectedAccessory != null))
                    Text(
                      "Adicione OBRIGATORIAMENTE o item, seu material, a cor do material e o acessório.",
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(color: Colors.red[900]),
                    ),
                  Divider(),
                  ElevatedButton.icon(
                    onPressed: (selectedItem == null ||
                            selectedMaterial == null ||
                            selectedMaterialColor == null ||
                            selectedAccessory == null)
                        ? null
                        : () {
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
        ) ??
        selectedItem;
    setState(() {});
  }

  Future<void> onSelectMaterial(Storage data) async {
    selectedMaterial = await showProductDetailDialog(
          context,
          "material",
          data.listMaterials,
        ) ??
        selectedMaterial;
    setState(() {});
  }

  Future<void> onSelectMaterialColor(Storage data) async {
    selectedMaterialColor = await showProductDetailDialog(
          context,
          "cor do material",
          data.listMaterialColors,
        ) ??
        selectedMaterialColor;

    setState(() {});
  }

  Future<void> onSelectTexture(Storage data) async {
    selectedTexture = await showProductDetailDialog(
          context,
          "textura",
          data.listTextures,
        ) ??
        selectedTexture;

    setState(() {});
  }

  Future<void> onSelectPocket(Storage data) async {
    selectedPocket = await showProductDetailDialog(
          context,
          "bolso",
          data.listPockets,
        ) ??
        selectedPocket;

    setState(() {});
  }

  Future<void> onSelectDetail(Storage data) async {
    selectedDetail = await showProductDetailDialog(
          context,
          "detalhe",
          data.listDetails,
        ) ??
        selectedDetail;

    setState(() {});
  }

  Future<void> onSelectBand(Storage data) async {
    selectedBand = await showProductDetailDialog(
          context,
          "faixa",
          data.listBands,
        ) ??
        selectedBand;

    setState(() {});
  }

  Future<void> onSelectBandColor(Storage data) async {
    selectedBandColor = await showProductDetailDialog(
          context,
          "cor da faixa",
          data.listBandColors,
        ) ??
        selectedBandColor;

    setState(() {});
  }

  Future<void> onSelectAccessory(Storage data) async {
    selectedAccessory = await showProductDetailDialog(
          context,
          "acessório",
          data.listAccessories,
        ) ??
        selectedAccessory;

    setState(() {});
  }

  void onSave({OrderItem? editModel}) async {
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
      initialsEmbroidered: initialsEmbroideredController.text,
      nameEmbroidered: nameEmbroideredController.text,
      isSuperimposed: isSuperimposed,
      isCursiveLetter: isCursiveLetter,
      frameType: frameType,
      obs: obsController.text,
    );

    if (widget.editModel != null) {
      orderItem.id = widget.editModel!.id;
      orderItem.amount = widget.editModel!.amount;
    }

    Navigator.pop(context, orderItem);
  }
}

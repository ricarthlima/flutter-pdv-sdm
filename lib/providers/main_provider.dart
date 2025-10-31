import 'dart:math';

import 'package:csv/csv.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_lilibaby/models/enums/frame_type.dart';
import 'package:uuid/uuid.dart';

import '../_core/helpers/detail_types.dart';
import '../_core/helpers/export_import_json_file.dart';
import '../data/storage_data.dart';
import '../models/local_data.dart';
import '../models/order.dart';
import '../models/order_detail.dart';
import '../models/order_item.dart';
import '../models/person_client.dart';
import '../models/product_detail.dart';
import '../services/local_data_service.dart';

class MainProvider extends ChangeNotifier {
  Storage currentStorage = Storage.empty();
  List<Storage> listStorage = [];

  List<OrderModel> listOrder = [];

  List<PersonClient> listClients = [];

  int currentVersion = 0;

  List<Storage> get listStorageSorted {
    List<Storage> result = List<Storage>.from(listStorage);
    result.sort((a, b) => b.version.compareTo(a.version));
    return result;
  }

  Future<void> fetchOrdersAndClients() async {
    listOrder = await LocalDataService.instance.readListOrders();
    listOrder.removeWhere((e) => orderItemExists(e));
    listOrder.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    listClients = await LocalDataService.instance.readListPersons();
  }

  // Future<void> fillFromRemote(int version) async {
  //   storageActive = await RealtimeService.instance.fetchFromRemote();
  //   await LocalDataService.instance.saveStorageLocal(storageActive, version);
  // }

  Future<void> fillFromLocal() async {
    currentVersion = await LocalDataService.instance.fetchLocalVersion();
    listStorage = await LocalDataService.instance.fetchAllStorageFromLocal();
    final query = listStorage.where((e) => e.version == currentVersion);

    if (query.isNotEmpty) {
      currentStorage = query.first;
    } else {
      currentStorage = listStorage.last;
      currentVersion = listStorage.last.version;
      await LocalDataService.instance.setLocalVersion(currentVersion);
    }
  }

  Future<void> saveOrder(OrderModel orderModel) async {
    int index = listOrder.indexWhere((e) => e.id == orderModel.id);

    if (index == -1) {
      listOrder.add(orderModel.copyWith(storageVersion: currentVersion));
    } else {
      listOrder[index] = orderModel;
    }

    listOrder.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

    notifyListeners();
    LocalDataService.instance.saveListOrders(listOrder);
  }

  Storage _defineStorage(int? storageVersion) {
    Storage localStorage = currentStorage.copyWith();

    if (storageVersion != null) {
      final query = listStorage.where((e) => e.version == storageVersion);

      if (query.isNotEmpty) {
        localStorage = query.first;
      }
    }

    return localStorage;
  }

  ProductDetail? getProductDetail({
    required OrderDetail detail,
    required DetailTypes type,
    required int? storageVersion,
  }) {
    if (detail.id == null) return null;

    Storage localStorage = _defineStorage(storageVersion);

    switch (type) {
      case DetailTypes.item:
        return localStorage.listItems.firstWhere((e) => e.id == detail.id);
      case DetailTypes.material:
        return localStorage.listMaterials.firstWhere((e) => e.id == detail.id);
      case DetailTypes.materialColor:
        return localStorage.listMaterialColors.firstWhere(
          (e) => e.id == detail.id,
        );
      case DetailTypes.texture:
        return localStorage.listTextures.firstWhere((e) => e.id == detail.id);
      case DetailTypes.pocket:
        return localStorage.listPockets.firstWhere((e) => e.id == detail.id);
      case DetailTypes.detail:
        return localStorage.listDetails.firstWhere((e) => e.id == detail.id);
      case DetailTypes.band:
        return localStorage.listBands.firstWhere((e) => e.id == detail.id);
      case DetailTypes.bandColor:
        return localStorage.listBandColors.firstWhere((e) => e.id == detail.id);
      case DetailTypes.accessory:
        return localStorage.listAccessories.firstWhere(
          (e) => e.id == detail.id,
        );
    }
  }

  String orderItemToMarkdown(OrderItem item, int? storageVersion) {
    String result = "";
    result +=
        "**Item:** ${getProductDetail(detail: item.item, type: DetailTypes.item, storageVersion: storageVersion)!.name}\n\n";

    result +=
        "**Material:** ${getProductDetail(detail: item.material, type: DetailTypes.material, storageVersion: storageVersion)!.name}\n\n";

    result +=
        "**Cor do material:** ${getProductDetail(detail: item.materialColor, type: DetailTypes.materialColor, storageVersion: storageVersion)!.name}\n\n";

    if (item.texture.id != null) {
      result +=
          "**Textura:** ${getProductDetail(detail: item.texture, type: DetailTypes.texture, storageVersion: storageVersion)!.name}\n\n";
    }
    if (item.pocket.id != null) {
      result +=
          "**Bolso:** ${getProductDetail(detail: item.pocket, type: DetailTypes.pocket, storageVersion: storageVersion)!.name}\n\n";
    }
    if (item.detail.id != null) {
      result +=
          "**Detalhe:** ${getProductDetail(detail: item.detail, type: DetailTypes.detail, storageVersion: storageVersion)!.name}\n\n";
    }
    if (item.band.id != null) {
      result +=
          "**Faixa:** ${getProductDetail(detail: item.band, type: DetailTypes.band, storageVersion: storageVersion)!.name}\n\n";
    }
    if (item.bandColor.id != null) {
      result +=
          "**Cor da Faixa:** ${getProductDetail(detail: item.bandColor, type: DetailTypes.bandColor, storageVersion: storageVersion)!.name}\n\n";
    }

    result +=
        "**Acessórios:** ${getProductDetail(detail: item.accessory, type: DetailTypes.accessory, storageVersion: storageVersion)!.name}\n\n";

    result += "**Nome no bordado**: ${item.nameEmbroidered}\n\n";
    result += "**Iniciais no bordado**: ${item.initialsEmbroidered}\n\n";

    if (item.isSuperimposed) {
      result += "**É SOBREPOSTO**\n\n";
    } else {
      if (item.isCursiveLetter) {
        result += "**Letra CURSIVA**\n\n";
      } else {
        result += "**Letra de FORMA**\n\n";
      }
      switch (item.frameType) {
        case FrameType.noFrame:
          result += "**SEM MOLDURA**\n\n";
        case FrameType.standard:
          result += "**NA MOLDURA PADRÃO**\n\n";
        case FrameType.foliage:
          result += "**NO BRASÃO DE FOLHAGENS**\n\n";
      }
    }

    result += "**OBSERVAÇÕES**: ${item.obs}\n\n";

    return result;
  }

  PersonClient? getClientByCPF(String cpf) {
    int index = listClients.indexWhere((e) => e.cpf == cpf);
    if (index != -1) {
      return listClients[index];
    }
    return null;
  }

  void savePerson(PersonClient personClient) {
    int index = listClients.indexWhere((e) => e.cpf == personClient.cpf);

    if (index != -1) {
      listClients[index] = personClient;
    } else {
      listClients.add(personClient);
    }

    notifyListeners();
    LocalDataService.instance.saveListClients(listClients);
  }

  void deleteOrder(OrderModel orderModel) {
    listOrder.removeWhere((e) => e.id == orderModel.id);

    notifyListeners();
    LocalDataService.instance.saveListOrders(listOrder);
  }

  int itemsPerPage = 20;

  int get totalHomePages => (listOrder.length / itemsPerPage).ceil();

  int get indexPage => (_currentHomePage * itemsPerPage);

  int get currentListCount => min(listOrder.length - indexPage, itemsPerPage);

  int _currentHomePage = 0;
  int get currentHomePage => _currentHomePage;
  set currentHomePage(int value) {
    _currentHomePage = value;
    notifyListeners();
  }

  void firstPage() {
    currentHomePage = 0;
    notifyListeners();
  }

  void nextHomePage() {
    currentHomePage++;
    notifyListeners();
  }

  void backHomePage() {
    currentHomePage--;
  }

  List<OrderModel> listOrderSearch = [];

  String? _homeSearch;
  String? get homeSearch => _homeSearch;
  set homeSearch(String? value) {
    _homeSearch = value;
    notifyListeners();
  }

  void filterOrdersByQuery() {
    if (_homeSearch == null) return;

    String rawQuery = _homeSearch!;
    List<OrderModel> orders = List<OrderModel>.from(listOrder);

    String normalize(String? s) {
      if (s == null) return '';
      String x = s.toLowerCase().trim();
      const Map<String, String> rep = {
        'á': 'a',
        'à': 'a',
        'â': 'a',
        'ã': 'a',
        'ä': 'a',
        'é': 'e',
        'è': 'e',
        'ê': 'e',
        'ë': 'e',
        'í': 'i',
        'ì': 'i',
        'î': 'i',
        'ï': 'i',
        'ó': 'o',
        'ò': 'o',
        'ô': 'o',
        'õ': 'o',
        'ö': 'o',
        'ú': 'u',
        'ù': 'u',
        'û': 'u',
        'ü': 'u',
        'ç': 'c',
      };
      rep.forEach((String k, String v) => x = x.replaceAll(k, v));
      return x;
    }

    String onlyDigits(String s) => s.replaceAll(RegExp(r'\D'), '');

    String q = normalize(rawQuery);
    if (q.isEmpty) return;

    List<String> tokens = q.split(RegExp(r'\s+'));

    List<OrderModel> result = orders.where((OrderModel o) {
      String idText = normalize(o.id);
      String clientName = normalize(o.personClient.name);

      // CPF: considerar tanto com pontuação quanto só dígitos
      String cpfText = normalize(o.personClient.cpf);
      String cpfDigits = onlyDigits(o.personClient.cpf);

      String itemNames = o.listItems.map((OrderItem it) {
        OrderDetail detail = it.item;
        ProductDetail? product = getProductDetail(
          detail: detail,
          type: DetailTypes.item,
          storageVersion: o.storageVersion,
        );
        return normalize(product?.name);
      }).join(' ');

      List<String> haystacksText = <String>[
        idText,
        clientName,
        itemNames,
        cpfText,
      ];
      List<String> haystacksDigits = <String>[cpfDigits];

      bool matches = tokens.every((String t) {
        String td = onlyDigits(t);
        bool textHit = haystacksText.any((String h) => h.contains(t));
        bool digitHit =
            td.isNotEmpty && haystacksDigits.any((String h) => h.contains(td));
        return textHit || digitHit;
      });

      return matches;
    }).toList();

    listOrderSearch = result;
    notifyListeners();
  }

  String formatOrderText(OrderModel order, {int leftCol = 50}) {
    String result = "";

    for (OrderItem orderItem in order.listItems) {
      ProductDetail? item = getProductDetail(
        detail: orderItem.item,
        type: DetailTypes.item,
        storageVersion: order.storageVersion,
      );

      ProductDetail? material = getProductDetail(
        detail: orderItem.material,
        type: DetailTypes.material,
        storageVersion: order.storageVersion,
      );

      ProductDetail? materialColor = getProductDetail(
        detail: orderItem.materialColor,
        type: DetailTypes.materialColor,
        storageVersion: order.storageVersion,
      );

      ProductDetail? texture = getProductDetail(
        detail: orderItem.texture,
        type: DetailTypes.texture,
        storageVersion: order.storageVersion,
      );

      ProductDetail? pocket = getProductDetail(
        detail: orderItem.pocket,
        type: DetailTypes.pocket,
        storageVersion: order.storageVersion,
      );

      ProductDetail? detail = getProductDetail(
        detail: orderItem.detail,
        type: DetailTypes.detail,
        storageVersion: order.storageVersion,
      );

      ProductDetail? band = getProductDetail(
        detail: orderItem.band,
        type: DetailTypes.band,
        storageVersion: order.storageVersion,
      );

      ProductDetail? bandColor = getProductDetail(
        detail: orderItem.bandColor,
        type: DetailTypes.bandColor,
        storageVersion: order.storageVersion,
      );

      ProductDetail? accessory = getProductDetail(
        detail: orderItem.accessory,
        type: DetailTypes.accessory,
        storageVersion: order.storageVersion,
      );

      String itemText = "";

      itemText += item!.name;

      if (orderItem.nameEmbroidered.isNotEmpty ||
          orderItem.initialsEmbroidered.isNotEmpty) {
        itemText += "".padRight(leftCol);
        if (orderItem.initialsEmbroidered != "") {
          itemText += "${orderItem.initialsEmbroidered}/";
        }
        itemText += orderItem.nameEmbroidered;
        if (orderItem.isSuperimposed) {
          itemText += " (SOBREPOSTO)";
        } else {
          itemText += " (";
          if (orderItem.isCursiveLetter) {
            itemText += "LETRA CURSIVA ";
          } else {
            itemText += "LETRA DE FORMA ";
          }
          itemText += switch (orderItem.frameType) {
            FrameType.noFrame => "SEM MOLDURA",
            FrameType.standard => "NA MOLDURA PADRÃO",
            FrameType.foliage => "NO BRASÃO DE FOLHAGENS",
          };
          itemText += ")";
        }
      }

      itemText += "\n";

      itemText += "${material?.name ?? ""} ";
      itemText += "${materialColor?.name ?? ""} ";

      if (texture != null) {
        itemText += "C/ ${texture.name} ";
      }

      if (pocket != null) {
        itemText += "C/ ${pocket.name} ";
      }

      if (detail != null) {
        itemText += "C/ DET. ${detail.name} ";
      }

      if (band != null) {
        itemText += "C/ ${band.name} ";
        itemText += "${bandColor?.name ?? ""} ";
      } else {
        itemText += "SEM FAIXA ";
      }

      if (accessory != null) {
        itemText += "C/ ${accessory.name} ";
      }

      if (orderItem.obs != "") {
        itemText += "\nOBSERVAÇÕES DO ITEM:";
        itemText += "\n${orderItem.obs}";
      }

      result += "\n\n$itemText";
    }

    if (order.obs != "" || order.isUrgent) {
      result += "\n\nOBSERVAÇÕES:\n";
      if (order.isUrgent) {
        result += "URGENTE\n";
      }
      result += order.obs;
    }

    return result.trim().toUpperCase();
  }

  void exportAllData() async {
    final localData = LocalData(
      orders: listOrder,
      clients: listClients,
      storages: listStorage,
      storageVersion: currentVersion,
    );

    if (kIsWeb) {
      downloadJson(fileName: 'export_data', jsonString: localData.toJson());
    } else {
      downloadJsonWithDialog('export_data', localData.toJson());
    }
  }

  void importAllData(String json) {
    final localData = LocalData.fromJson(json);
    listOrder = localData.orders;
    listClients = localData.clients;
    currentVersion = localData.storageVersion;
    currentStorage = localData.storages
        .where((e) => e.version == localData.storageVersion)
        .first;
    notifyListeners();
    LocalDataService.instance.saveListOrders(listOrder);
    LocalDataService.instance.saveListClients(listClients);
    LocalDataService.instance.saveAllStorage(listStorage);
    LocalDataService.instance.setLocalVersion(currentVersion);
  }

  bool orderItemExists(OrderModel order) {
    for (OrderItem item in order.listItems) {
      if (currentStorage.listItems.where((e) => e.id == item.id).isEmpty) {
        return false;
      }
    }
    return true;
  }

  Future<void> addStorageFromCsv(String csvData) async {
    Storage storage = Storage.empty();
    storage.version = currentVersion + 1;

    final converter = CsvToListConverter(fieldDelimiter: ',');
    final List<List<dynamic>> rows;

    try {
      rows = converter.convert(csvData);
    } catch (e) {
      throw Exception("CSV mal formatado");
    }

    final itemNames = <String>{};
    final materialNames = <String>{};
    final materialColorNames = <String>{};
    final textureNames = <String>{};
    final pocketNames = <String>{};
    final detailNames = <String>{};
    final bandNames = <String>{};
    final bandColorNames = <String>{};
    final accessoryNames = <String>{};

    for (final row in rows.skip(1)) {
      // Validação básica para garantir que a linha tem colunas suficientes
      if (row.length < 9) {
        continue; // Pula linhas mal formatadas ou vazias
      }

      // Função auxiliar interna para adicionar ao Set se não for nulo/vazio
      void addToSet(Set<String> targetSet, dynamic cellValue) {
        if (cellValue != null) {
          final value = cellValue.toString().trim();
          if (value.isNotEmpty) {
            targetSet.add(value);
          }
        }
      }

      addToSet(itemNames, row[0]);
      addToSet(materialNames, row[1]);
      addToSet(materialColorNames, row[2]);
      addToSet(textureNames, row[3]);
      addToSet(pocketNames, row[4]);
      addToSet(detailNames, row[5]);
      addToSet(bandNames, row[6]);
      addToSet(bandColorNames, row[7]);
      addToSet(accessoryNames, row[8]);

      ProductDetail createDetail(String name) {
        return ProductDetail(
          id: Uuid().v4(),
          code: '',
          name: name,
          obs: '',
          nameInner: null,
        );
      }

      storage.listItems = itemNames.map(createDetail).toList();
      storage.listMaterials = materialNames.map(createDetail).toList();
      storage.listMaterialColors =
          materialColorNames.map(createDetail).toList();
      storage.listTextures = textureNames.map(createDetail).toList();
      storage.listPockets = pocketNames.map(createDetail).toList();
      storage.listDetails = detailNames.map(createDetail).toList();
      storage.listBands = bandNames.map(createDetail).toList();
      storage.listBandColors = bandColorNames.map(createDetail).toList();
      storage.listAccessories = accessoryNames.map(createDetail).toList();
    }

    listStorage.add(storage);
    currentVersion = storage.version;
    currentStorage = storage;

    notifyListeners();

    LocalDataService.instance.saveAllStorage(listStorage);
    LocalDataService.instance.setLocalVersion(currentVersion);
  }

  void changeStorage(Storage storage) {
    currentVersion = storage.version;
    currentStorage = storage;
    LocalDataService.instance.setLocalVersion(currentVersion);
    notifyListeners();
  }

  Storage getStorageByVersion(int storageVersion) {
    return listStorage.firstWhere((e) => e.version == storageVersion);
  }
}

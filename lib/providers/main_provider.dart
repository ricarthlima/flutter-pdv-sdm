import 'dart:math';

import 'package:flutter/material.dart';

import '../_core/helpers/detail_types.dart';
import '../data/storage_data.dart';
import '../models/order.dart';
import '../models/order_detail.dart';
import '../models/order_item.dart';
import '../models/person_client.dart';
import '../models/product_detail.dart';
import '../services/local_data_service.dart';
import '../services/realtime_service.dart';

class MainProvider extends ChangeNotifier {
  Storage storage = Storage.empty();
  List<OrderModel> listOrder = [];

  List<PersonClient> listPersons = [];

  Future<void> onInitialize() async {
    listOrder = await LocalDataService.instance.readListOrders();
    listOrder.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

    listPersons = await LocalDataService.instance.readListPersons();
  }

  Future<void> fillFromRemote(int version) async {
    storage = await RealtimeService.instance.fetchFromRemote();
    await LocalDataService.instance.saveStorageLocal(storage, version);
  }

  Future<void> fillFromLocal() async {
    storage = await LocalDataService.instance.fetchStorageFromLocal();
  }

  Future<void> saveOrder(OrderModel orderModel) async {
    int index = listOrder.indexWhere((e) => e.id == orderModel.id);

    if (index == -1) {
      listOrder.add(orderModel);
    } else {
      listOrder[index] = orderModel;
    }

    listOrder.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

    notifyListeners();
    LocalDataService.instance.saveListOrders(listOrder);
  }

  ProductDetail? getProductDetail({
    required OrderDetail detail,
    required DetailTypes type,
  }) {
    if (detail.id == null) return null;
    switch (type) {
      case DetailTypes.item:
        return storage.listItems.firstWhere((e) => e.id == detail.id);
      case DetailTypes.material:
        return storage.listMaterials.firstWhere((e) => e.id == detail.id);
      case DetailTypes.materialColor:
        return storage.listMaterialColors.firstWhere(
          (e) => e.id == detail.id,
        );
      case DetailTypes.texture:
        return storage.listTextures.firstWhere((e) => e.id == detail.id);
      case DetailTypes.pocket:
        return storage.listPockets.firstWhere((e) => e.id == detail.id);
      case DetailTypes.detail:
        return storage.listDetails.firstWhere((e) => e.id == detail.id);
      case DetailTypes.band:
        return storage.listBands.firstWhere((e) => e.id == detail.id);
      case DetailTypes.bandColor:
        return storage.listBandColors.firstWhere((e) => e.id == detail.id);
      case DetailTypes.accessory:
        return storage.listAccessories.firstWhere(
          (e) => e.id == detail.id,
        );
    }
  }

  PersonClient? getClientByCPF(String cpf) {
    int index = listPersons.indexWhere((e) => e.cpf == cpf);
    if (index != -1) {
      return listPersons[index];
    }
    return null;
  }

  void savePerson(PersonClient personClient) {
    int index = listPersons.indexWhere((e) => e.cpf == personClient.cpf);

    if (index != -1) {
      listPersons[index] = personClient;
    } else {
      listPersons.add(personClient);
    }

    notifyListeners();
    LocalDataService.instance.saveListPersons(listPersons);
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

  String formatOrderText(OrderModel order, {int leftCol = 40}) {
    String? pdName(OrderDetail d, DetailTypes t) {
      if (d.id == null) return d.obs.trim().isEmpty ? null : d.obs;
      final dynamic pd = getProductDetail(detail: d, type: t);
      final String? n = (pd?.name ?? pd?.title ?? pd?.label)?.toString();
      return (n == null || n.trim().isEmpty) ? null : n;
    }

    String? embroideryRight(OrderItem it) {
      final String name = it.nameEmbroidered.trim();
      if (name.isEmpty) return null;
      final String initials = name.characters.first.toUpperCase();
      final List<String> extras = <String>[];
      if (it.isInitialFramed) extras.add('SOBREPOSTO');
      if (it.isCursiveLetter) extras.add('CURSIVA');
      final String suffix = extras.isEmpty ? '' : ' (${extras.join(', ')})';
      return '$initials / ${name.toUpperCase()}$suffix';
    }

    String padRow(String left, String? right) {
      if (right == null || right.isEmpty) return left;
      final int w = leftCol <= 0 ? 1 : leftCol;
      final String l = left.length >= w ? '$left  ' : left.padRight(w);
      return '$l$right';
    }

    String secondLine(OrderItem it) {
      final List<String> parts = <String>[];

      final String? material = pdName(it.material, DetailTypes.material);
      final String? materialColor =
          pdName(it.materialColor, DetailTypes.materialColor);
      if (material != null) parts.add(material.toUpperCase());
      if (materialColor != null) parts.add(materialColor.toUpperCase());

      final String? band = pdName(it.band, DetailTypes.band);
      final String? bandColor = pdName(it.bandColor, DetailTypes.bandColor);
      if (band != null) {
        final String tail =
            bandColor == null ? '' : ' ${bandColor.toUpperCase()}';
        parts.add('C/ ${band.toUpperCase()}$tail'.trim());
      }

      final String? texture = pdName(it.texture, DetailTypes.texture);
      if (texture != null) parts.add('C/ ${texture.toUpperCase()}');

      final String? pocket = pdName(it.pocket, DetailTypes.pocket);
      if (pocket != null) parts.add('C/ ${pocket.toUpperCase()}');

      final String? detail = pdName(it.detail, DetailTypes.detail);
      if (detail != null) parts.add('C/ ${detail.toUpperCase()}');

      final String? accessory = pdName(it.accessory, DetailTypes.accessory);
      if (accessory != null) parts.add('C/ ${accessory.toUpperCase()}');

      return parts.join(' ');
    }

    final StringBuffer out = StringBuffer();

    for (final OrderItem it in order.listItems) {
      final String itemName =
          (pdName(it.item, DetailTypes.item) ?? '').toUpperCase();
      final String line1 = padRow(itemName, embroideryRight(it));
      final String line2 = secondLine(it);

      out.writeln(line1);
      if (line2.isNotEmpty) out.writeln(line2);
      out.writeln();
    }

    out.writeln('OBSERVAÇÕES:');
    for (final OrderItem it in order.listItems) {
      final String obs = it.obs.trim();
      if (obs.isNotEmpty) {
        final String itemName =
            (pdName(it.item, DetailTypes.item) ?? '').toUpperCase();
        out.writeln('- $itemName: $obs');
      }
    }

    return out.toString().trimRight();
  }
}

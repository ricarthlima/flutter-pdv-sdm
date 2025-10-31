import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/storage_data.dart';
import '../models/order.dart';
import '../models/person_client.dart';

abstract class _PrefsKeys {
  static const String version = "LOCAL_VERSION";
  // static const String storage = "LOCAL_DATA";
  static const String storages = "LOCAL_STORAGES";
  static const String orders = "LOCAL_ORDERS";
  static const String persons = "LOCAL_PERSONS";
}

class LocalDataService {
  LocalDataService._();
  static final _instance = LocalDataService._();
  static LocalDataService get instance => _instance;

  Future<int> fetchLocalVersion() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_PrefsKeys.version) ?? 0;
  }

  Future<void> setLocalVersion(int version) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt(_PrefsKeys.version, version);
  }

  // // STORAGE: Dados dos produtos
  // Future<void> saveStorageLocal(Storage data, int version) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   prefs.setInt(_PrefsKeys.version, version);
  //   prefs.setString(_PrefsKeys.storage, data.toJson());
  // }

  // Future<Storage> fetchStorageFromLocal() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? query = prefs.getString(_PrefsKeys.storage);

  //   if (query != null) {
  //     return Storage.fromJson(query);
  //   } else {
  //     return _fromAsset();
  //   }
  // }

  Future<List<Storage>> fetchAllStorageFromLocal() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? query = prefs.getStringList(_PrefsKeys.storages);

    if (query != null) {
      List<Storage> listStorage = [];
      for (String str in query) {
        listStorage.add(Storage.fromJson(str));
      }
      listStorage.sort((a, b) => a.version.compareTo(b.version));
      return listStorage;
    } else {
      return [await _fromAsset()];
    }
  }

  Future<void> saveAllStorage(List<Storage> listStorage) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setStringList(
        _PrefsKeys.storages,
        listStorage.map((storage) {
          return storage.toJson();
        }).toList());
  }

  Future<Storage> _fromAsset() async {
    String jsonString = await rootBundle.loadString(
      'assets/data/storage_data.json',
    );
    Map<String, dynamic> jsonMap = json.decode(jsonString);
    Storage storage = Storage.fromMap(jsonMap);
    return storage;
  }

  // ORDERS: Registro dos pedidos
  Future<List<OrderModel>> readListOrders() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? query = prefs.getStringList(_PrefsKeys.orders);

    if (query != null) {
      List<OrderModel> listOrder =
          query.map((e) => OrderModel.fromJson(e)).toList();
      return listOrder;
    } else {
      return [];
    }
  }

  Future<void> saveListOrders(List<OrderModel> data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setStringList(
        _PrefsKeys.orders, data.map((e) => e.toJson()).toList());
  }

  // PERSONS: Registro das pessoas
  Future<List<PersonClient>> readListPersons() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? query = prefs.getStringList(_PrefsKeys.persons);

    if (query != null) {
      List<PersonClient> listPerson =
          query.map((e) => PersonClient.fromJson(e)).toList();
      return listPerson;
    } else {
      return [];
    }
  }

  Future<void> saveListClients(List<PersonClient> data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setStringList(
        _PrefsKeys.persons, data.map((e) => e.toJson()).toList());
  }
}

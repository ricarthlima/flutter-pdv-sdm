import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../data/storage_data.dart';
import 'order.dart';
import 'person_client.dart';

class LocalData {
  List<OrderModel> orders;
  List<PersonClient> clients;
  Storage storage;
  int storageVersion;

  LocalData({
    required this.orders,
    required this.clients,
    required this.storage,
    required this.storageVersion,
  });

  LocalData copyWith({
    List<OrderModel>? orders,
    List<PersonClient>? clients,
    Storage? storage,
    int? storageVersion,
  }) {
    return LocalData(
      orders: orders ?? this.orders,
      clients: clients ?? this.clients,
      storage: storage ?? this.storage,
      storageVersion: storageVersion ?? this.storageVersion,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'orders': orders.map((x) => x.toMap()).toList(),
      'clients': clients.map((x) => x.toMap()).toList(),
      'storage': storage.toMap(),
      'storageVersion': storageVersion,
    };
  }

  factory LocalData.fromMap(Map<String, dynamic> map) {
    return LocalData(
      orders: List<OrderModel>.from(
          map['orders']?.map((x) => OrderModel.fromMap(x))),
      clients: List<PersonClient>.from(
          map['clients']?.map((x) => PersonClient.fromMap(x))),
      storage: Storage.fromMap(map['storage']),
      storageVersion: map['storageVersion']?.toInt() ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory LocalData.fromJson(String source) =>
      LocalData.fromMap(json.decode(source));

  @override
  String toString() {
    return 'LocalData(orders: $orders, clients: $clients, storage: $storage, storageVersion: $storageVersion)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is LocalData &&
        listEquals(other.orders, orders) &&
        listEquals(other.clients, clients) &&
        other.storage == storage &&
        other.storageVersion == storageVersion;
  }

  @override
  int get hashCode {
    return orders.hashCode ^
        clients.hashCode ^
        storage.hashCode ^
        storageVersion.hashCode;
  }
}

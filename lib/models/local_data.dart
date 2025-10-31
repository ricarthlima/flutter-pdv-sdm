import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../data/storage_data.dart';
import 'order.dart';
import 'person_client.dart';

class LocalData {
  List<OrderModel> orders;
  List<PersonClient> clients;
  List<Storage> storages;
  int storageVersion;

  LocalData({
    required this.orders,
    required this.clients,
    required this.storages,
    required this.storageVersion,
  });

  LocalData copyWith({
    List<OrderModel>? orders,
    List<PersonClient>? clients,
    List<Storage>? storages,
    int? storageVersion,
  }) {
    return LocalData(
      orders: orders ?? this.orders,
      clients: clients ?? this.clients,
      storages: storages ?? this.storages,
      storageVersion: storageVersion ?? this.storageVersion,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'orders': orders.map((x) => x.toMap()).toList(),
      'clients': clients.map((x) => x.toMap()).toList(),
      'storages': storages.map((x) => x.toMap()).toList(),
      'storageVersion': storageVersion,
    };
  }

  factory LocalData.fromMap(Map<String, dynamic> map) {
    return LocalData(
      orders: List<OrderModel>.from(
          map['orders']?.map((x) => OrderModel.fromMap(x))),
      clients: List<PersonClient>.from(
          map['clients']?.map((x) => PersonClient.fromMap(x))),
      storages:
          List<Storage>.from(map['storages']?.map((x) => Storage.fromMap(x))),
      storageVersion: map['storageVersion']?.toInt() ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory LocalData.fromJson(String source) =>
      LocalData.fromMap(json.decode(source));

  @override
  String toString() {
    return 'LocalData(orders: $orders, clients: $clients, storages: $storages, storageVersion: $storageVersion)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is LocalData &&
        listEquals(other.orders, orders) &&
        listEquals(other.clients, clients) &&
        listEquals(other.storages, storages) &&
        other.storageVersion == storageVersion;
  }

  @override
  int get hashCode {
    return orders.hashCode ^
        clients.hashCode ^
        storages.hashCode ^
        storageVersion.hashCode;
  }
}

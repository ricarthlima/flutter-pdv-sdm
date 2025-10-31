import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'address.dart';
import 'enums/deliver_type.dart';
import 'order_item.dart';
import 'payment.dart';
import 'person_client.dart';

class OrderModel {
  String id;

  bool isPackage;
  bool isPayed;
  bool isUrgent;

  PersonClient personClient;
  Address? deliverAddress;
  bool isSameAddress;

  DateTime orderDate;
  DateTime arrivalDate;

  DeliverType deliverType;

  List<OrderItem> listItems;

  Payment payment;

  String obs;

  int storageVersion;

  DateTime createdAt;
  DateTime updatedAt;

  OrderModel({
    required this.id,
    required this.isPackage,
    required this.isPayed,
    required this.isUrgent,
    required this.personClient,
    this.deliverAddress,
    required this.isSameAddress,
    required this.orderDate,
    required this.arrivalDate,
    required this.deliverType,
    required this.listItems,
    required this.payment,
    required this.obs,
    required this.storageVersion,
    required this.createdAt,
    required this.updatedAt,
  });

  OrderModel copyWith({
    String? id,
    bool? isPackage,
    bool? isPayed,
    bool? isUrgent,
    PersonClient? personClient,
    ValueGetter<Address?>? deliverAddress,
    bool? isSameAddress,
    DateTime? orderDate,
    DateTime? arrivalDate,
    DeliverType? deliverType,
    List<OrderItem>? listItems,
    Payment? payment,
    String? obs,
    int? storageVersion,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OrderModel(
      id: id ?? this.id,
      isPackage: isPackage ?? this.isPackage,
      isPayed: isPayed ?? this.isPayed,
      isUrgent: isUrgent ?? this.isUrgent,
      personClient: personClient ?? this.personClient,
      deliverAddress:
          deliverAddress != null ? deliverAddress() : this.deliverAddress,
      isSameAddress: isSameAddress ?? this.isSameAddress,
      orderDate: orderDate ?? this.orderDate,
      arrivalDate: arrivalDate ?? this.arrivalDate,
      deliverType: deliverType ?? this.deliverType,
      listItems: listItems ?? this.listItems,
      payment: payment ?? this.payment,
      obs: obs ?? this.obs,
      storageVersion: storageVersion ?? this.storageVersion,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'isPackage': isPackage,
      'isPayed': isPayed,
      'isUrgent': isUrgent,
      'personClient': personClient.toMap(),
      'deliverAddress': deliverAddress?.toMap(),
      'isSameAddress': isSameAddress,
      'orderDate': orderDate.millisecondsSinceEpoch,
      'arrivalDate': arrivalDate.millisecondsSinceEpoch,
      'deliverType': deliverType.toMap(),
      'listItems': listItems.map((x) => x.toMap()).toList(),
      'payment': payment.toMap(),
      'obs': obs,
      'storageVersion': storageVersion,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      id: map['id'] ?? '',
      isPackage: map['isPackage'] ?? false,
      isPayed: map['isPayed'] ?? false,
      isUrgent: map['isUrgent'] ?? false,
      personClient: PersonClient.fromMap(map['personClient']),
      deliverAddress: map['deliverAddress'] != null
          ? Address.fromMap(map['deliverAddress'])
          : null,
      isSameAddress: map['isSameAddress'] ?? false,
      orderDate: DateTime.fromMillisecondsSinceEpoch(map['orderDate']),
      arrivalDate: DateTime.fromMillisecondsSinceEpoch(map['arrivalDate']),
      deliverType: DeliverType.fromMap(map['deliverType']),
      listItems: List<OrderItem>.from(
          map['listItems']?.map((x) => OrderItem.fromMap(x))),
      payment: Payment.fromMap(map['payment']),
      obs: map['obs'] ?? '',
      storageVersion: map['storageVersion'] ?? 0,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updatedAt']),
    );
  }

  String toJson() => json.encode(toMap());

  factory OrderModel.fromJson(String source) =>
      OrderModel.fromMap(json.decode(source));

  @override
  String toString() {
    return 'OrderModel(id: $id, isPackage: $isPackage, isPayed: $isPayed, isUrgent: $isUrgent, personClient: $personClient, deliverAddress: $deliverAddress, isSameAddress: $isSameAddress, orderDate: $orderDate, arrivalDate: $arrivalDate, deliverType: $deliverType, listItems: $listItems, payment: $payment, obs: $obs, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is OrderModel &&
        other.id == id &&
        other.isPackage == isPackage &&
        other.isPayed == isPayed &&
        other.isUrgent == isUrgent &&
        other.personClient == personClient &&
        other.deliverAddress == deliverAddress &&
        other.isSameAddress == isSameAddress &&
        other.orderDate == orderDate &&
        other.arrivalDate == arrivalDate &&
        other.deliverType == deliverType &&
        listEquals(other.listItems, listItems) &&
        other.payment == payment &&
        other.obs == obs &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        isPackage.hashCode ^
        isPayed.hashCode ^
        isUrgent.hashCode ^
        personClient.hashCode ^
        deliverAddress.hashCode ^
        isSameAddress.hashCode ^
        orderDate.hashCode ^
        arrivalDate.hashCode ^
        deliverType.hashCode ^
        listItems.hashCode ^
        payment.hashCode ^
        obs.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }
}

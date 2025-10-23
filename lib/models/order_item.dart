import 'dart:convert';

import 'package:flutter_lilibaby/models/enums/frame_type.dart';

import 'order_detail.dart';

class OrderItem {
  String id;

  int amount;

  OrderDetail item;
  OrderDetail material;
  OrderDetail materialColor;
  OrderDetail texture;
  OrderDetail pocket;
  OrderDetail detail;
  OrderDetail band;
  OrderDetail bandColor;
  OrderDetail accessory;

  bool isSuperimposed;
  bool isCursiveLetter;
  FrameType frameType;

  String initialsEmbroidered;
  String nameEmbroidered;

  String obs;

  OrderItem({
    required this.id,
    required this.amount,
    required this.item,
    required this.material,
    required this.materialColor,
    required this.texture,
    required this.pocket,
    required this.detail,
    required this.band,
    required this.bandColor,
    required this.accessory,
    required this.isSuperimposed,
    required this.isCursiveLetter,
    required this.frameType,
    required this.initialsEmbroidered,
    required this.nameEmbroidered,
    required this.obs,
  });

  OrderItem copyWith({
    String? id,
    int? amount,
    OrderDetail? item,
    OrderDetail? material,
    OrderDetail? materialColor,
    OrderDetail? texture,
    OrderDetail? pocket,
    OrderDetail? detail,
    OrderDetail? band,
    OrderDetail? bandColor,
    OrderDetail? accessory,
    bool? isSuperimposed,
    bool? isCursiveLetter,
    FrameType? frameType,
    String? initialsEmbroidered,
    String? nameEmbroidered,
    String? obs,
  }) {
    return OrderItem(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      item: item ?? this.item,
      material: material ?? this.material,
      materialColor: materialColor ?? this.materialColor,
      texture: texture ?? this.texture,
      pocket: pocket ?? this.pocket,
      detail: detail ?? this.detail,
      band: band ?? this.band,
      bandColor: bandColor ?? this.bandColor,
      accessory: accessory ?? this.accessory,
      isSuperimposed: isSuperimposed ?? this.isSuperimposed,
      isCursiveLetter: isCursiveLetter ?? this.isCursiveLetter,
      frameType: frameType ?? this.frameType,
      initialsEmbroidered: initialsEmbroidered ?? this.initialsEmbroidered,
      nameEmbroidered: nameEmbroidered ?? this.nameEmbroidered,
      obs: obs ?? this.obs,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'amount': amount,
      'item': item.toMap(),
      'material': material.toMap(),
      'materialColor': materialColor.toMap(),
      'texture': texture.toMap(),
      'pocket': pocket.toMap(),
      'detail': detail.toMap(),
      'band': band.toMap(),
      'bandColor': bandColor.toMap(),
      'accessory': accessory.toMap(),
      'isCursiveLetter': isCursiveLetter,
      'frameType': frameType.name,
      'initialsEmbroidered': initialsEmbroidered,
      'nameEmbroidered': nameEmbroidered,
      'obs': obs,
    };
  }

  factory OrderItem.fromMap(Map<String, dynamic> map) {
    return OrderItem(
      id: map['id'] ?? '',
      amount: map['amount']?.toInt() ?? 0,
      item: OrderDetail.fromMap(map['item']),
      material: OrderDetail.fromMap(map['material']),
      materialColor: OrderDetail.fromMap(map['materialColor']),
      texture: OrderDetail.fromMap(map['texture']),
      pocket: OrderDetail.fromMap(map['pocket']),
      detail: OrderDetail.fromMap(map['detail']),
      band: OrderDetail.fromMap(map['band']),
      bandColor: OrderDetail.fromMap(map['bandColor']),
      accessory: OrderDetail.fromMap(map['accessory']),
      isCursiveLetter: map['isCursiveLetter'] ?? false,
      frameType: map['frameType'] != null
          ? FrameType.values.firstWhere((e) => e.name == map['frameType'])
          : FrameType.noFrame,
      isSuperimposed: map['isSuperimposed'] ?? false,
      initialsEmbroidered: map['initialsEmbroidered'] ?? '',
      nameEmbroidered: map['nameEmbroidered'] ?? '',
      obs: map['obs'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory OrderItem.fromJson(String source) =>
      OrderItem.fromMap(json.decode(source));

  @override
  String toString() {
    return 'OrderItem(id: $id, amount: $amount, item: $item, material: $material, materialColor: $materialColor, texture: $texture, pocket: $pocket, detail: $detail, band: $band, bandColor: $bandColor, accessory: $accessory, isCursiveLetter: $isCursiveLetter, frameType: $frameType, nameEmbroidered: $nameEmbroidered, obs: $obs)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is OrderItem &&
        other.id == id &&
        other.amount == amount &&
        other.item == item &&
        other.material == material &&
        other.materialColor == materialColor &&
        other.texture == texture &&
        other.pocket == pocket &&
        other.detail == detail &&
        other.band == band &&
        other.bandColor == bandColor &&
        other.accessory == accessory &&
        other.isCursiveLetter == isCursiveLetter &&
        other.frameType == frameType &&
        other.nameEmbroidered == nameEmbroidered &&
        other.obs == obs;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        amount.hashCode ^
        item.hashCode ^
        material.hashCode ^
        materialColor.hashCode ^
        texture.hashCode ^
        pocket.hashCode ^
        detail.hashCode ^
        band.hashCode ^
        bandColor.hashCode ^
        accessory.hashCode ^
        isCursiveLetter.hashCode ^
        frameType.hashCode ^
        nameEmbroidered.hashCode ^
        obs.hashCode;
  }
}

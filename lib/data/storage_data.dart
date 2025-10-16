// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../models/product_detail.dart';

class Storage {
  List<ProductDetail> listItems = [];
  List<ProductDetail> listMaterials = [];
  List<ProductDetail> listMaterialColors = [];
  List<ProductDetail> listTextures = [];
  List<ProductDetail> listPockets = [];
  List<ProductDetail> listDetails = [];
  List<ProductDetail> listBands = [];
  List<ProductDetail> listBandColors = [];
  List<ProductDetail> listAccessories = [];

  Storage.empty();

  Storage({
    required this.listItems,
    required this.listMaterials,
    required this.listMaterialColors,
    required this.listTextures,
    required this.listPockets,
    required this.listDetails,
    required this.listBands,
    required this.listBandColors,
    required this.listAccessories,
  });

  Storage copyWith({
    List<ProductDetail>? listItems,
    List<ProductDetail>? listMaterials,
    List<ProductDetail>? listMaterialColors,
    List<ProductDetail>? listTextures,
    List<ProductDetail>? listPockets,
    List<ProductDetail>? listDetails,
    List<ProductDetail>? listBands,
    List<ProductDetail>? listBandColors,
    List<ProductDetail>? listAccessories,
  }) {
    return Storage(
      listItems: listItems ?? this.listItems,
      listMaterials: listMaterials ?? this.listMaterials,
      listMaterialColors: listMaterialColors ?? this.listMaterialColors,
      listTextures: listTextures ?? this.listTextures,
      listPockets: listPockets ?? this.listPockets,
      listDetails: listDetails ?? this.listDetails,
      listBands: listBands ?? this.listBands,
      listBandColors: listBandColors ?? this.listBandColors,
      listAccessories: listAccessories ?? this.listAccessories,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'listItems': listItems.map((x) => x.toMap()).toList(),
      'listMaterials': listMaterials.map((x) => x.toMap()).toList(),
      'listMaterialColors': listMaterialColors.map((x) => x.toMap()).toList(),
      'listTextures': listTextures.map((x) => x.toMap()).toList(),
      'listPockets': listPockets.map((x) => x.toMap()).toList(),
      'listDetails': listDetails.map((x) => x.toMap()).toList(),
      'listBands': listBands.map((x) => x.toMap()).toList(),
      'listBandColors': listBandColors.map((x) => x.toMap()).toList(),
      'listAccessories': listAccessories.map((x) => x.toMap()).toList(),
    };
  }

  factory Storage.fromMap(Map<String, dynamic> map) {
    return Storage(
      listItems: List<ProductDetail>.from(
        (map['listItems'] as List<dynamic>).map(
          (x) => ProductDetail.fromMap(x as Map<String, dynamic>),
        ),
      ),
      listMaterials: List<ProductDetail>.from(
        (map['listMaterials'] as List<dynamic>).map(
          (x) => ProductDetail.fromMap(x as Map<String, dynamic>),
        ),
      ),
      listMaterialColors: List<ProductDetail>.from(
        (map['listMaterialColors'] as List<dynamic>).map(
          (x) => ProductDetail.fromMap(x as Map<String, dynamic>),
        ),
      ),
      listTextures: List<ProductDetail>.from(
        (map['listTextures'] as List<dynamic>).map(
          (x) => ProductDetail.fromMap(x as Map<String, dynamic>),
        ),
      ),
      listPockets: List<ProductDetail>.from(
        (map['listPockets'] as List<dynamic>).map(
          (x) => ProductDetail.fromMap(x as Map<String, dynamic>),
        ),
      ),
      listDetails: List<ProductDetail>.from(
        (map['listDetails'] as List<dynamic>).map(
          (x) => ProductDetail.fromMap(x as Map<String, dynamic>),
        ),
      ),
      listBands: List<ProductDetail>.from(
        (map['listBands'] as List<dynamic>).map(
          (x) => ProductDetail.fromMap(x as Map<String, dynamic>),
        ),
      ),
      listBandColors: List<ProductDetail>.from(
        (map['listBandColors'] as List<dynamic>).map(
          (x) => ProductDetail.fromMap(x as Map<String, dynamic>),
        ),
      ),
      listAccessories: List<ProductDetail>.from(
        (map['listAccessories'] as List<dynamic>).map(
          (x) => ProductDetail.fromMap(x as Map<String, dynamic>),
        ),
      ),
    );
  }

  String toJson() => json.encode(toMap());

  factory Storage.fromJson(String source) =>
      Storage.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Storage(listItems: $listItems, listMaterials: $listMaterials, listMaterialColors: $listMaterialColors, listTextures: $listTextures, listPockets: $listPockets, listDetails: $listDetails, listBands: $listBands, listBandColors: $listBandColors, listAccessories: $listAccessories)';
  }

  @override
  bool operator ==(covariant Storage other) {
    if (identical(this, other)) return true;

    return listEquals(other.listItems, listItems) &&
        listEquals(other.listMaterials, listMaterials) &&
        listEquals(other.listMaterialColors, listMaterialColors) &&
        listEquals(other.listTextures, listTextures) &&
        listEquals(other.listPockets, listPockets) &&
        listEquals(other.listDetails, listDetails) &&
        listEquals(other.listBands, listBands) &&
        listEquals(other.listBandColors, listBandColors) &&
        listEquals(other.listAccessories, listAccessories);
  }

  @override
  int get hashCode {
    return listItems.hashCode ^
        listMaterials.hashCode ^
        listMaterialColors.hashCode ^
        listTextures.hashCode ^
        listPockets.hashCode ^
        listDetails.hashCode ^
        listBands.hashCode ^
        listBandColors.hashCode ^
        listAccessories.hashCode;
  }
}

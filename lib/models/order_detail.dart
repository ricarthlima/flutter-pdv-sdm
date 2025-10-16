// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/widgets.dart';

class OrderDetail {
  String? id;
  String obs;

  OrderDetail({this.id, required this.obs});

  OrderDetail copyWith({ValueGetter<String?>? id, String? obs}) {
    return OrderDetail(id: id != null ? id() : this.id, obs: obs ?? this.obs);
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'obs': obs};
  }

  factory OrderDetail.fromMap(Map<String, dynamic> map) {
    return OrderDetail(id: map['id'], obs: map['obs'] ?? '');
  }

  String toJson() => json.encode(toMap());

  factory OrderDetail.fromJson(String source) =>
      OrderDetail.fromMap(json.decode(source));

  @override
  String toString() => 'OrderDetail(id: $id, obs: $obs)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is OrderDetail && other.id == id && other.obs == obs;
  }

  @override
  int get hashCode => id.hashCode ^ obs.hashCode;
}

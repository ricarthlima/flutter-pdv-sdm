import 'dart:convert';

class ProductDetail {
  String id;
  String code;
  String name;
  String obs;
  String? nameInner;

  String get nameInnerOrName => nameInner ?? name;

  ProductDetail({
    required this.id,
    required this.code,
    required this.name,
    required this.obs,
    this.nameInner,
  });

  ProductDetail copyWith({
    String? id,
    String? code,
    String? name,
    String? obs,
    String? nameInner,
  }) {
    return ProductDetail(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      obs: obs ?? this.obs,
      nameInner: nameInner ?? this.nameInner,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'code': code,
      'name': name,
      'obs': obs,
      'nameInner': nameInner,
    };
  }

  factory ProductDetail.fromMap(Map<String, dynamic> map) {
    return ProductDetail(
      id: map['id'] ?? '',
      code: map['code'] ?? '',
      name: map['name'] ?? '',
      obs: map['obs'] ?? '',
      nameInner: map['nameInner'],
    );
  }

  String toJson() => json.encode(toMap());

  factory ProductDetail.fromJson(String source) =>
      ProductDetail.fromMap(json.decode(source));

  @override
  String toString() {
    return 'OrderDetail(id: $id, code: $code, name: $name, obs: $obs)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ProductDetail &&
        other.id == id &&
        other.code == code &&
        other.name == name &&
        other.obs == obs;
  }

  @override
  int get hashCode {
    return id.hashCode ^ code.hashCode ^ name.hashCode ^ obs.hashCode;
  }
}

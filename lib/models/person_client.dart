import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'address.dart';

class PersonClient {
  String cpf;

  String name;
  List<String> phone;
  String email;
  Address address;

  PersonClient({
    required this.cpf,
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
  });

  PersonClient copyWith({
    String? cpf,
    String? name,
    List<String>? phone,
    String? email,
    Address? address,
  }) {
    return PersonClient(
      cpf: cpf ?? this.cpf,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      address: address ?? this.address,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'cpf': cpf,
      'name': name,
      'phone': phone,
      'email': email,
      'address': address.toMap(),
    };
  }

  factory PersonClient.fromMap(Map<String, dynamic> map) {
    return PersonClient(
      cpf: map['cpf'] ?? '',
      name: map['name'] ?? '',
      phone: List<String>.from(map['phone']),
      email: map['email'] ?? '',
      address: Address.fromMap(map['address']),
    );
  }

  String toJson() => json.encode(toMap());

  factory PersonClient.fromJson(String source) =>
      PersonClient.fromMap(json.decode(source));

  @override
  String toString() {
    return 'PersonClient(cpf: $cpf, name: $name, phone: $phone, email: $email, address: $address)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is PersonClient &&
        other.cpf == cpf &&
        other.name == name &&
        listEquals(other.phone, phone) &&
        other.email == email &&
        other.address == address;
  }

  @override
  int get hashCode {
    return cpf.hashCode ^
        name.hashCode ^
        phone.hashCode ^
        email.hashCode ^
        address.hashCode;
  }
}

import 'dart:convert';

class Address {
  String address;
  String number;
  String complement;
  String neighbor;
  String city;
  String state;
  String cep;

  Address({
    required this.address,
    required this.number,
    required this.complement,
    required this.neighbor,
    required this.city,
    required this.state,
    required this.cep,
  });

  Address copyWith({
    String? address,
    String? number,
    String? complement,
    String? neighbor,
    String? city,
    String? state,
    String? cep,
  }) {
    return Address(
      address: address ?? this.address,
      number: number ?? this.number,
      complement: complement ?? this.complement,
      neighbor: neighbor ?? this.neighbor,
      city: city ?? this.city,
      state: state ?? this.state,
      cep: cep ?? this.cep,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'address': address,
      'number': number,
      'complement': complement,
      'neighbor': neighbor,
      'city': city,
      'state': state,
      'cep': cep,
    };
  }

  factory Address.fromMap(Map<String, dynamic> map) {
    return Address(
      address: map['address'] ?? '',
      number: map['number'] ?? '',
      complement: map['complement'] ?? '',
      neighbor: map['neighbor'] ?? '',
      city: map['city'] ?? '',
      state: map['state'] ?? '',
      cep: map['cep'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory Address.fromJson(String source) =>
      Address.fromMap(json.decode(source));

  @override
  String toString() {
    return 'Address(address: $address, number: $number, complement: $complement, neighbor: $neighbor, city: $city, state: $state, cep: $cep)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Address &&
        other.address == address &&
        other.number == number &&
        other.complement == complement &&
        other.neighbor == neighbor &&
        other.city == city &&
        other.state == state &&
        other.cep == cep;
  }

  @override
  int get hashCode {
    return address.hashCode ^
        number.hashCode ^
        complement.hashCode ^
        neighbor.hashCode ^
        city.hashCode ^
        state.hashCode ^
        cep.hashCode;
  }
}

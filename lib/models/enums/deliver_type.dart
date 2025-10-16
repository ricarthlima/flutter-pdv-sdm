// ignore_for_file: public_member_api_docs, sort_constructors_first

enum DeliverType {
  withdrawal,
  correios;

  String toMap() {
    return name;
  }

  static DeliverType fromMap(String value) {
    return DeliverType.values.where((e) => e.name == value).first;
  }
}

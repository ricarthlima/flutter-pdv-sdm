import 'dart:convert';

import 'package:flutter/widgets.dart';

class Payment {
  double? cash;
  double? pix;
  double? debit;
  int? creditPortions;
  double? creditValue;
  int? linkPortions;
  double? linkValue;

  Payment({
    this.cash,
    this.pix,
    this.debit,
    this.creditPortions,
    this.creditValue,
    this.linkPortions,
    this.linkValue,
  });

  Payment copyWith({
    ValueGetter<double?>? cash,
    ValueGetter<double?>? pix,
    ValueGetter<double?>? debit,
    ValueGetter<int?>? creditPortions,
    ValueGetter<double?>? creditValue,
    ValueGetter<int?>? linkPortions,
    ValueGetter<double?>? linkValue,
  }) {
    return Payment(
      cash: cash != null ? cash() : this.cash,
      pix: pix != null ? pix() : this.pix,
      debit: debit != null ? debit() : this.debit,
      creditPortions: creditPortions != null
          ? creditPortions()
          : this.creditPortions,
      creditValue: creditValue != null ? creditValue() : this.creditValue,
      linkPortions: linkPortions != null ? linkPortions() : this.linkPortions,
      linkValue: linkValue != null ? linkValue() : this.linkValue,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'cash': cash,
      'pix': pix,
      'debit': debit,
      'creditPortions': creditPortions,
      'creditValue': creditValue,
      'linkPortions': linkPortions,
      'linkValue': linkValue,
    };
  }

  factory Payment.fromMap(Map<String, dynamic> map) {
    return Payment(
      cash: map['cash']?.toDouble(),
      pix: map['pix']?.toDouble(),
      debit: map['debit']?.toDouble(),
      creditPortions: map['creditPortions']?.toInt(),
      creditValue: map['creditValue']?.toDouble(),
      linkPortions: map['linkPortions']?.toInt(),
      linkValue: map['linkValue']?.toDouble(),
    );
  }

  String toJson() => json.encode(toMap());

  factory Payment.fromJson(String source) =>
      Payment.fromMap(json.decode(source));

  @override
  String toString() {
    return 'Payment(cash: $cash, pix: $pix, debit: $debit, creditPortions: $creditPortions, creditValue: $creditValue, linkPortions: $linkPortions, linkValue: $linkValue)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Payment &&
        other.cash == cash &&
        other.pix == pix &&
        other.debit == debit &&
        other.creditPortions == creditPortions &&
        other.creditValue == creditValue &&
        other.linkPortions == linkPortions &&
        other.linkValue == linkValue;
  }

  @override
  int get hashCode {
    return cash.hashCode ^
        pix.hashCode ^
        debit.hashCode ^
        creditPortions.hashCode ^
        creditValue.hashCode ^
        linkPortions.hashCode ^
        linkValue.hashCode;
  }
}

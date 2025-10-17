import 'package:flutter_lilibaby/_core/helpers/calculate_total.dart';
import 'package:flutter_lilibaby/models/payment.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('calculateTotal soma corretamente com parcelas', () {
    Payment p = Payment(
      cash: 10,
      debit: 5,
      pix: 20,
      creditValue: 100,
      creditPortions: 3,
      linkValue: 50,
      linkPortions: 2,
    );
    expect(calculateTotal(p), 10 + 5 + 20 + 100 * 3 + 50 * 2);
  });

  test('calculateTotal trata nulos como zero', () {
    Payment p = Payment();
    expect(calculateTotal(p), 0);
  });
}

import '../../models/payment.dart';

double calculateTotal(Payment payment) {
  return (payment.cash ?? 0) +
      (payment.debit ?? 0) +
      (payment.pix ?? 0) +
      ((payment.creditValue ?? 0) * (payment.creditPortions ?? 1)) +
      ((payment.linkValue ?? 0) * (payment.linkPortions ?? 1));
}

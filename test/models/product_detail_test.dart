import 'package:flutter_lilibaby/models/product_detail.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ProductDetail toMap/fromMap round-trip', () {
    ProductDetail a = ProductDetail(
      id: 'id1',
      code: 'C-01',
      name: 'Produto',
      obs: 'Obs',
      nameInner: 'Interno',
    );
    Map<String, dynamic> map = a.toMap();
    ProductDetail b = ProductDetail.fromMap(map);
    expect(b, a);
  });

  test('ProductDetail toJson/fromJson round-trip', () {
    ProductDetail a = ProductDetail(
      id: 'id2',
      code: 'C-02',
      name: 'Outro',
      obs: '',
    );
    String js = a.toJson();
    ProductDetail b = ProductDetail.fromJson(js);
    expect(b, a);
  });
}

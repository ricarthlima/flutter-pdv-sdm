import 'package:flutter/material.dart';
import 'package:flutter_lilibaby/models/product_detail.dart';
import 'package:flutter_lilibaby/ui/home/dialogs/widgets/product_detail_select_item.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('ProductDetailSelectItem mostra título e dispara onSearchPressed',
      (tester) async {
    bool tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ProductDetailSelectItem(
            title: 'Item',
            value: ProductDetail(id: '1', code: 'C1', name: 'Nome', obs: ''),
            obsController: TextEditingController(),
            onSearchPressed: () {
              tapped = true;
            },
          ),
        ),
      ),
    );

    expect(find.textContaining('Item'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.search));
    await tester.pump();
    expect(tapped, isTrue);
  });
}

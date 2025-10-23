import 'package:flutter/material.dart';
import 'package:flutter_lilibaby/data/storage_data.dart';
import 'package:flutter_lilibaby/models/address.dart';
import 'package:flutter_lilibaby/models/enums/deliver_type.dart';
import 'package:flutter_lilibaby/models/enums/frame_type.dart';
import 'package:flutter_lilibaby/models/order.dart';
import 'package:flutter_lilibaby/models/order_detail.dart';
import 'package:flutter_lilibaby/models/order_item.dart';
import 'package:flutter_lilibaby/models/payment.dart';
import 'package:flutter_lilibaby/models/person_client.dart';
import 'package:flutter_lilibaby/models/product_detail.dart';
import 'package:flutter_lilibaby/providers/main_provider.dart';
import 'package:flutter_lilibaby/ui/home/home_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart';

OrderModel buildOrderWithItem({required String name}) {
  return OrderModel(
    id: 'ORD',
    isPackage: false,
    isPayed: false,
    isUrgent: true,
    personClient: PersonClient(
      cpf: '000',
      name: name,
      phone: ['(00) 00000-0000'],
      email: 'x@x.com',
      address: Address(
        address: 'Rua',
        number: '1',
        complement: '',
        neighbor: 'Bairro',
        city: 'Cidade',
        state: 'ST',
        cep: '00000-000',
      ),
    ),
    deliverAddress: null,
    isSameAddress: true,
    orderDate: DateTime(2024, 1, 1),
    arrivalDate: DateTime(2024, 1, 2),
    deliverType: DeliverType.withdrawal,
    listItems: [
      OrderItem(
        id: 'it1',
        amount: 1,
        item: OrderDetail(id: 'i1', obs: ''),
        material: OrderDetail(id: null, obs: ''),
        materialColor: OrderDetail(id: null, obs: ''),
        texture: OrderDetail(id: null, obs: ''),
        pocket: OrderDetail(id: null, obs: ''),
        detail: OrderDetail(id: null, obs: ''),
        band: OrderDetail(id: null, obs: ''),
        bandColor: OrderDetail(id: null, obs: ''),
        accessory: OrderDetail(id: null, obs: ''),
        isCursiveLetter: false,
        frameType: FrameType.noFrame,
        initialsEmbroidered: '',
        nameEmbroidered: '',
        isSuperimposed: false,
        obs: '',
      )
    ],
    payment: Payment(cash: 123.45),
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
    obs: '',
  );
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await initializeDateFormatting('pt_BR', null);
  });

  testWidgets('HomeScreen exibe app bar, FAB e item de pedido', (tester) async {
    MainProvider mp = MainProvider();
    mp.storage = Storage(
      listItems: [
        ProductDetail(id: 'i1', code: 'COD', name: 'Item 1', obs: '')
      ],
      listMaterials: [],
      listMaterialColors: [],
      listTextures: [],
      listPockets: [],
      listDetails: [],
      listBands: [],
      listBandColors: [],
      listAccessories: [],
    );
    mp.listOrder = [buildOrderWithItem(name: 'Cliente X')];

    await tester.pumpWidget(
      MultiProvider(
        providers: [ChangeNotifierProvider.value(value: mp)],
        child: const MaterialApp(home: HomeScreen()),
      ),
    );

    expect(find.text('Gerenciador de pedidos'), findsOneWidget);
    expect(find.byTooltip('Adicionar pedido'), findsOneWidget);
    expect(find.textContaining('Pedido de Cliente X'), findsOneWidget);
    expect(find.textContaining('Item 1'), findsOneWidget);
  });
}

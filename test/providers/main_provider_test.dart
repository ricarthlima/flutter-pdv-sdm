import 'package:flutter_lilibaby/_core/helpers/detail_types.dart';
import 'package:flutter_lilibaby/data/storage_data.dart';
import 'package:flutter_lilibaby/models/address.dart';
import 'package:flutter_lilibaby/models/enums/deliver_type.dart';
import 'package:flutter_lilibaby/models/order.dart';
import 'package:flutter_lilibaby/models/order_detail.dart';
import 'package:flutter_lilibaby/models/payment.dart';
import 'package:flutter_lilibaby/models/person_client.dart';
import 'package:flutter_lilibaby/models/product_detail.dart';
import 'package:flutter_lilibaby/providers/main_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

OrderModel buildOrder({required String id, required DateTime updated}) {
  return OrderModel(
    id: id,
    isPackage: false,
    isPayed: false,
    isUrgent: false,
    personClient: PersonClient(
      cpf: '00000000000',
      name: 'Cliente Teste',
      phone: ['(00) 00000-0000'],
      email: 'teste@ex.com',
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
    listItems: [],
    payment: Payment(cash: 10),
    createdAt: updated,
    updatedAt: updated,
    obs: '',
  );
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  test('getProductDetail retorna item correto por tipo', () {
    MainProvider mp = MainProvider();
    mp.storage = Storage(
      listItems: [ProductDetail(id: 'i1', code: 'IT', name: 'Item', obs: '')],
      listMaterials: [
        ProductDetail(id: 'm1', code: 'MA', name: 'Mat', obs: '')
      ],
      listMaterialColors: [
        ProductDetail(id: 'mc1', code: 'MC', name: 'Cor', obs: '')
      ],
      listTextures: [ProductDetail(id: 't1', code: 'TX', name: 'Tex', obs: '')],
      listPockets: [
        ProductDetail(id: 'p1', code: 'PK', name: 'Bolso', obs: '')
      ],
      listDetails: [ProductDetail(id: 'd1', code: 'DT', name: 'Det', obs: '')],
      listBands: [ProductDetail(id: 'b1', code: 'BD', name: 'Faixa', obs: '')],
      listBandColors: [
        ProductDetail(id: 'bc1', code: 'BC', name: 'CorF', obs: '')
      ],
      listAccessories: [
        ProductDetail(id: 'a1', code: 'AC', name: 'Acess', obs: '')
      ],
    );

    expect(
      mp
          .getProductDetail(
              detail: OrderDetail(id: 'i1', obs: ''), type: DetailTypes.item)
          ?.name,
      'Item',
    );
    expect(
      mp
          .getProductDetail(
              detail: OrderDetail(id: 'm1', obs: ''),
              type: DetailTypes.material)
          ?.code,
      'MA',
    );
    expect(
      mp
          .getProductDetail(
              detail: OrderDetail(id: 'mc1', obs: ''),
              type: DetailTypes.materialColor)
          ?.id,
      'mc1',
    );
    expect(
      mp
          .getProductDetail(
              detail: OrderDetail(id: 't1', obs: ''), type: DetailTypes.texture)
          ?.name,
      'Tex',
    );
    expect(
      mp
          .getProductDetail(
              detail: OrderDetail(id: 'p1', obs: ''), type: DetailTypes.pocket)
          ?.name,
      'Bolso',
    );
    expect(
      mp
          .getProductDetail(
              detail: OrderDetail(id: 'd1', obs: ''), type: DetailTypes.detail)
          ?.name,
      'Det',
    );
    expect(
      mp
          .getProductDetail(
              detail: OrderDetail(id: 'b1', obs: ''), type: DetailTypes.band)
          ?.name,
      'Faixa',
    );
    expect(
      mp
          .getProductDetail(
              detail: OrderDetail(id: 'bc1', obs: ''),
              type: DetailTypes.bandColor)
          ?.name,
      'CorF',
    );
    expect(
      mp
          .getProductDetail(
              detail: OrderDetail(id: 'a1', obs: ''),
              type: DetailTypes.accessory)
          ?.name,
      'Acess',
    );
  });

  test('addPerson e getClientByCPF funcionam', () {
    MainProvider mp = MainProvider();
    PersonClient p = PersonClient(
      cpf: '123',
      name: 'X',
      phone: ['1'],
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
    );
    mp.savePerson(p);
    expect(mp.getClientByCPF('123')?.name, 'X');
  });

  test('saveOrder insere/ordena e deleteOrder remove', () async {
    MainProvider mp = MainProvider();
    OrderModel a = buildOrder(id: 'A', updated: DateTime(2024, 1, 1));
    OrderModel b = buildOrder(id: 'B', updated: DateTime(2025, 1, 1));

    await mp.saveOrder(a);
    await mp.saveOrder(b);

    expect(mp.listOrder.first.id, 'B');

    mp.deleteOrder(b);
    expect(mp.listOrder.map((e) => e.id).toList(), ['A']);
  });

  test('saveOrder atualiza quando id já existe', () async {
    MainProvider mp = MainProvider();
    OrderModel a = buildOrder(id: 'A', updated: DateTime(2024, 1, 1));
    await mp.saveOrder(a);

    OrderModel a2 = a.copyWith(updatedAt: DateTime(2026, 1, 1));
    await mp.saveOrder(a2);

    expect(mp.listOrder.length, 1);
    expect(mp.listOrder.first.updatedAt.year, 2026);
  });
}

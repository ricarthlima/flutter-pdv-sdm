import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../../_core/helpers/detail_types.dart';
import '../../../models/enums/deliver_type.dart';
import '../../../models/order.dart';
import '../../../models/order_detail.dart';
import '../../../models/order_item.dart';
import '../../../providers/main_provider.dart';

Future<void> printOrderSlip(OrderModel order, MainProvider mainProvider) async {
  await Printing.layoutPdf(
    onLayout: (PdfPageFormat format) async =>
        _buildOrderPdf(order, format, mainProvider),
    name: 'Encomenda_${order.id}',
    usePrinterSettings: true,
  );
}

Future<Uint8List> _buildOrderPdf(
  OrderModel order,
  PdfPageFormat format,
  MainProvider mainProvider,
) async {
  final doc = pw.Document();
  final theme = pw.ThemeData.withFont(
    base: pw.Font.helvetica(),
    bold: pw.Font.helveticaBold(),
    italic: pw.Font.helveticaOblique(),
    boldItalic: pw.Font.helveticaBoldOblique(),
  );

  String dt(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
  String clientName() => order.personClient.name.trim();
  String clientPhone() {
    try {
      final list = order.personClient.phone;
      if (list.isEmpty) return '';
      return list.first.trim();
    } catch (_) {
      return '';
    }
  }

  String deliver() => (order.deliverType == DeliverType.withdrawal
          ? 'RETIRADA EM LOJA'
          : 'CORREIOS')
      .toUpperCase();

  pw.Widget storeHeader() => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'SONHOS DA MAMÃE',
            style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 2),
          pw.Text('www.sonhosdamamae.com.br'),
          pw.RichText(
            text: pw.TextSpan(children: [
              pw.TextSpan(
                  text: 'WhatsApp: ',
                  style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
              pw.TextSpan(text: '(11) 98559-9797'),
            ]),
          ),
          pw.Text('Rua Maria Marcolina, 351 – Brás – São Paulo'),
        ],
      );

  pw.Widget kvPlain(String k, String v, {double? w}) => pw.Container(
        width: w,
        padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 6),
        child: pw.RichText(
          text: pw.TextSpan(children: [
            pw.TextSpan(
                text: '$k: ',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
            pw.TextSpan(text: v),
          ]),
        ),
      );

  pw.Widget check(bool value, String label) => pw.Row(
        mainAxisSize: pw.MainAxisSize.min,
        children: [
          pw.Container(
            width: 10,
            height: 10,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.grey800, width: 1),
            ),
            child: value
                ? pw.Center(
                    child: pw.Container(
                        width: 6, height: 6, color: PdfColors.black),
                  )
                : null,
          ),
          pw.SizedBox(width: 6),
          pw.Text(label),
        ],
      );

  String pdName(
    OrderDetail d,
    DetailTypes t,
    MainProvider p,
    OrderModel o,
  ) {
    final pd = p.getProductDetail(
        detail: d, type: t, storageVersion: o.storageVersion);
    final String n = (pd?.name ?? d.obs).toString();
    return n.trim();
  }

  List<pw.Widget> itemRows(
    OrderItem it,
    MainProvider p,
    OrderModel o,
  ) {
    final left = pdName(it.item, DetailTypes.item, p, o).toUpperCase();
    final right = it.nameEmbroidered.trim().isEmpty
        ? null
        : (() {
            final extras = <String>[];
            // if (it.isInitialFramed) extras.add('SOBREPOSTO');
            if (it.isCursiveLetter) extras.add('CURSIVA');
            final suf = extras.isEmpty ? '' : ' (${extras.join(', ')})';
            final initials = it.nameEmbroidered.trim()[0].toUpperCase();
            return '$initials / ${it.nameEmbroidered.toUpperCase()}$suf';
          })();

    final spec = <String>[];
    final mat = pdName(it.material, DetailTypes.material, p, o);
    final col = pdName(it.materialColor, DetailTypes.materialColor, p, o);
    if (mat.isNotEmpty) spec.add(mat.toUpperCase());
    if (col.isNotEmpty) spec.add('C/ FAIXA ${col.toUpperCase()}');

    final band = pdName(it.band, DetailTypes.band, p, o);
    if (band.isNotEmpty) spec.add('C/ ${band.toUpperCase()}');

    final bandColor = pdName(it.bandColor, DetailTypes.bandColor, p, o);
    if (bandColor.isNotEmpty) spec.add(bandColor.toUpperCase());

    final texture = pdName(it.texture, DetailTypes.texture, p, o);
    if (texture.isNotEmpty) spec.add('C/ ${texture.toUpperCase()}');

    final pocket = pdName(it.pocket, DetailTypes.pocket, p, o);
    if (pocket.isNotEmpty) spec.add('C/ ${pocket.toUpperCase()}');

    final detail = pdName(it.detail, DetailTypes.detail, p, o);
    if (detail.isNotEmpty) spec.add('C/ ${detail.toUpperCase()}');

    final accessory = pdName(it.accessory, DetailTypes.accessory, p, o);
    if (accessory.isNotEmpty) spec.add('C/ ${accessory.toUpperCase()}');

    return [
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            width: 30,
            alignment: pw.Alignment.centerLeft,
            child: pw.Text(it.amount.toString().padLeft(2, '0')),
          ),
          pw.Expanded(
            child: pw.Text(left,
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
          ),
          if (right != null)
            pw.Container(
              width: 200,
              alignment: pw.Alignment.centerRight,
              child: pw.Text(right),
            ),
        ],
      ),
      if (spec.isNotEmpty)
        pw.Padding(
          padding: const pw.EdgeInsets.only(left: 30),
          child: pw.Text(spec.join(' ')),
        ),
      if (it.obs.trim().isNotEmpty)
        pw.Padding(
          padding: const pw.EdgeInsets.only(left: 30, top: 2),
          child: pw.Text('Obs.: ${it.obs.trim()}'),
        ),
      pw.SizedBox(height: 8),
    ];
  }

  doc.addPage(
    pw.Page(
      pageFormat: format,
      theme: theme,
      margin: const pw.EdgeInsets.all(18),
      build: (ctx) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.stretch,
          children: [
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Expanded(child: storeHeader()),
                pw.SizedBox(width: 8),
                pw.Container(
                  padding:
                      const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColors.grey700),
                  ),
                  child: pw.Text('Nº ${order.id}'),
                ),
              ],
            ),
            pw.SizedBox(height: 6),
            if (order.isUrgent)
              pw.Align(
                alignment: pw.Alignment.centerRight,
                child: pw.Text('URGENTE',
                    style: pw.TextStyle(
                        fontSize: 14, fontWeight: pw.FontWeight.bold)),
              ),
            pw.SizedBox(height: 8),
            pw.Divider(height: 1, color: PdfColors.grey700),
            pw.SizedBox(height: 8),
            pw.Column(children: [
              pw.Row(children: [
                kvPlain('Cliente', clientName(), w: 260),
                pw.SizedBox(width: 8),
                kvPlain('Telefone/WhatsApp', clientPhone(), w: 180),
                pw.SizedBox(width: 8),
                kvPlain('Entrega', deliver(), w: 160),
              ]),
              pw.SizedBox(height: 4),
              pw.Row(children: [
                kvPlain('Data da compra', dt(order.orderDate), w: 140),
                pw.SizedBox(width: 8),
                kvPlain('Chegada/Retirada', dt(order.arrivalDate), w: 160),
                pw.SizedBox(width: 8),
                kvPlain('Pago', order.isPayed ? 'SIM' : 'NÃO', w: 80),
              ]),
            ]),
            pw.SizedBox(height: 10),
            pw.Container(
              padding: const pw.EdgeInsets.all(8),
              decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey700)),
              child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Row(children: [
                          check(!order.listItems.any((e) => e.isCursiveLetter),
                              'Letra de Forma'),
                          pw.SizedBox(width: 14),
                          check(order.listItems.any((e) => e.isCursiveLetter),
                              'Letra Cursiva'),
                        ]),
                        // pw.Row(children: [
                        //   check(order.listItems.any((e) => e.isInitialFramed),
                        //       'Com moldura'),
                        //   pw.SizedBox(width: 14),
                        //   check(!order.listItems.any((e) => e.isInitialFramed),
                        //       'Sem moldura'),
                        // ]),
                      ],
                    ),
                  ]),
            ),
            pw.SizedBox(height: 10),
            pw.Container(
              padding: const pw.EdgeInsets.all(8),
              decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey700)),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Row(children: [
                    pw.Container(
                        width: 30,
                        child: pw.Text('Qt',
                            style:
                                pw.TextStyle(fontWeight: pw.FontWeight.bold))),
                    pw.Expanded(
                        child: pw.Text('Descrição',
                            style:
                                pw.TextStyle(fontWeight: pw.FontWeight.bold))),
                    pw.Container(
                        width: 200,
                        alignment: pw.Alignment.centerRight,
                        child: pw.Text('Bordado',
                            style:
                                pw.TextStyle(fontWeight: pw.FontWeight.bold))),
                  ]),
                  pw.Divider(),
                  ...order.listItems.expand(
                    (element) => itemRows(element, mainProvider, order),
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 10),
            pw.Container(
              padding: const pw.EdgeInsets.all(8),
              height: 80,
              decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey700)),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('OBSERVAÇÕES:',
                      style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                  pw.SizedBox(height: 4),
                  pw.Text(order.obs.trim().isNotEmpty ? order.obs.trim() : ''),
                ],
              ),
            ),
            pw.SizedBox(height: 8),
            if (order.isPayed)
              pw.Align(
                alignment: pw.Alignment.centerRight,
                child: pw.Container(
                  padding: const pw.EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  decoration: pw.BoxDecoration(
                    border:
                        pw.Border.all(color: PdfColors.green800, width: 1.5),
                  ),
                  child: pw.Text('ENCOMENDA PAGA',
                      style: pw.TextStyle(color: PdfColors.green800)),
                ),
              ),
          ],
        );
      },
    ),
  );

  return doc.save();
}

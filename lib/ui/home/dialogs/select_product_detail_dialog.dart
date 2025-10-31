import 'package:flutter/material.dart';

import '../../../models/product_detail.dart';
import '../../_core/dimensions.dart';

Future<ProductDetail?> showProductDetailDialog(
  BuildContext context,
  String title,
  List<ProductDetail> listPD,
) {
  return showDialog<ProductDetail>(
    context: context,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        child: _ProductDetailDialog(title: title, listPD: listPD),
      );
    },
  );
}

class _ProductDetailDialog extends StatefulWidget {
  final String title;
  final List<ProductDetail> listPD;
  const _ProductDetailDialog({required this.title, required this.listPD});

  @override
  State<_ProductDetailDialog> createState() => __ProductDetailDialogState();
}

class __ProductDetailDialogState extends State<_ProductDetailDialog> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width(context) / 2,
      height: width(context) / 2,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(width: 4, color: Colors.white),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Text(
            "Selecione ${widget.title}",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Divider(),
          Flexible(
            child: ListView(
              children: <Widget>[
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.select_all, color: Colors.red),
                      title: Text(
                        "(NENHUM)",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),
                  ] +
                  widget.listPD.map((e) {
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.select_all),
                      title: RichText(
                        text: TextSpan(
                          children: [
                            // TextSpan(
                            //   text: e.code,
                            //   style: TextStyle(fontWeight: FontWeight.bold),
                            // ),
                            // TextSpan(text: " - ${e.name}"),
                            TextSpan(text: e.name),
                          ],
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      onTap: () {
                        Navigator.pop(context, e);
                      },
                    );
                  }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

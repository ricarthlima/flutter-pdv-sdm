import 'package:flutter/material.dart';

import '../../../../models/product_detail.dart';

class ProductDetailSelectItem extends StatelessWidget {
  final String title;
  final ProductDetail? value;
  final TextEditingController obsController;
  final Function onSearchPressed;
  final bool isMandatory;

  const ProductDetailSelectItem({
    super.key,
    required this.title,
    required this.value,
    required this.obsController,
    required this.onSearchPressed,
    this.isMandatory = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          width: 1,
          color: const Color.fromARGB(255, 159, 159, 159),
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        spacing: 8,
        children: [
          InkWell(
            onTap: () => onSearchPressed(),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                spacing: 8,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "$title ${(value != null) ? '' : '(Clique para adicionar)'}",
                          style: TextStyle(
                            color: value == null
                                ? isMandatory
                                    ? Colors.red
                                    : Colors.blueGrey
                                : Colors.green,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        if (value != null)
                          RichText(
                            text: TextSpan(
                              children: [
                                // TextSpan(
                                //   text: value!.code,
                                //   style: TextStyle(
                                //     fontWeight: FontWeight.bold,
                                //   ),
                                // ),
                                // TextSpan(text: " - ${value!.name}"),
                                TextSpan(text: value!.name),
                              ],
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          ),
                      ],
                    ),
                  ),
                  Icon(Icons.search, size: 40),
                ],
              ),
            ),
          ),
          // SizedBox(
          //   width: width(context),
          //   child: Opacity(
          //     opacity: 0.66,
          //     child: TextFormField(
          //       controller: obsController,
          //       maxLength: 100,
          //       decoration: InputDecoration(
          //         counterText: '',
          //         label: Text(
          //           "(Opcional) Detalhes sobre $title",
          //           style: Theme.of(
          //             context,
          //           ).textTheme.bodySmall?.copyWith(color: AppColors.textDark),
          //         ),
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}

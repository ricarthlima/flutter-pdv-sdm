import 'package:flutter/material.dart';

void showWipSnackbar(BuildContext context, {String? message}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message ?? "Ainda não implementado."),
    ),
  );
}

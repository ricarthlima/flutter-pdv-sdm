// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';

/// Exibe um diálogo para o usuário selecionar uma Data e, opcionalmente, um Horário.
///
/// Retorna um [DateTime] com a data e hora selecionadas, ou `null` se o usuário cancelar.
///
/// [context]: O BuildContext da aplicação.
/// [pickTime]: Se for `true` (padrão), também pedirá ao usuário para selecionar a hora.
Future<DateTime?> showDateTimePickDialog({
  required BuildContext context,
  bool pickTime = true,
}) async {
  // 1. Seleção da Data
  final DateTime? date = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime(2000), // Data mínima
    lastDate: DateTime(2100), // Data máxima
    helpText: 'Selecione a Data',
    cancelText: 'Cancelar',
    confirmText: 'Confirmar',
  );

  // Se o usuário cancelou a seleção da data, retorna null imediatamente.
  if (date == null) {
    return null;
  }

  // Se a hora não for necessária, retorna apenas a data no início do dia (00:00:00)
  if (!pickTime) {
    return date;
  }

  // 2. Seleção da Hora (opcional)
  final TimeOfDay? time = await showTimePicker(
    context: context,
    initialTime: TimeOfDay.now(),
    helpText: 'Selecione a Hora',
    cancelText: 'Cancelar',
    confirmText: 'Confirmar',
  );

  // Se o usuário selecionou a data, mas cancelou a hora, ainda assim a gente
  // retorna a data que ele selecionou, mas com a hora zerada (00:00:00).
  // Se você preferir retornar `null` se ele cancelar a hora, mude o trecho abaixo.
  if (time == null) {
    return date;
  }

  // 3. Combinação da Data e Hora
  // Cria um novo DateTime combinando a data selecionada com a hora selecionada.
  final DateTime combinedDateTime = DateTime(
    date.year,
    date.month,
    date.day,
    time.hour,
    time.minute,
  );

  return combinedDateTime;
}

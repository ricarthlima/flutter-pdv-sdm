// Com FileSaver (Web, Android, iOS, Windows, macOS, Linux)
import 'dart:convert';
import 'dart:typed_data';

import 'package:file_saver/file_saver.dart';
import 'package:file_selector/file_selector.dart';
import 'package:path/path.dart' as p;

Future<void> downloadJson(
    {required String fileName, required String jsonString}) async {
  Uint8List bytes = Uint8List.fromList(utf8.encode(jsonString));
  await FileSaver.instance.saveFile(
    name: fileName.replaceAll(RegExp(r'\.json$'), ''),
    bytes: bytes,
    fileExtension: 'json',
    mimeType: MimeType.json,
  );
}

Future<void> downloadJsonWithDialog(String fileName, String jsonString) async {
  final XTypeGroup typeGroup = const XTypeGroup(
    label: 'JSON',
    extensions: ['json'],
  );

  final String suggested =
      fileName.toLowerCase().endsWith('.json') ? fileName : '$fileName.json';

  final FileSaveLocation? location = await getSaveLocation(
    acceptedTypeGroups: [typeGroup],
    suggestedName: suggested,
    confirmButtonText: 'Salvar',
  );
  if (location == null) return; // usuário cancelou

  String targetPath = location.path;
  if (p.extension(targetPath).toLowerCase() != '.json') {
    targetPath = p.setExtension(targetPath, '.json');
  }

  final bytes = utf8.encode(jsonString);
  await XFile.fromData(
    bytes,
    mimeType: 'application/json',
  ).saveTo(targetPath);
}

Future<String?> pickAndReadJson() async {
  final XTypeGroup typeGroup = const XTypeGroup(
    label: 'JSON',
    extensions: ['json'],
  );

  final XFile? file = await openFile(
    acceptedTypeGroups: [typeGroup],
    confirmButtonText: 'Abrir',
  );

  if (file == null) return null; // usuário cancelou

  // Lê o conteúdo como string (UTF-8)
  return await file.readAsString(encoding: utf8);
}

Future<String?> pickAndReadCsv() async {
  final XTypeGroup typeGroup = const XTypeGroup(
    label: 'CSV', // Mudou aqui
    extensions: ['csv'], // E aqui
  );

  final XFile? file = await openFile(
    acceptedTypeGroups: [typeGroup],
    confirmButtonText: 'Abrir',
  );

  if (file == null) return null;

  String result = await file.readAsString(encoding: utf8);
  return result;
}

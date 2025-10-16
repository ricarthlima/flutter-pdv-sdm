import 'package:http/http.dart' as http;

import '../_core/exceptions/remote_server_generic_exception.dart';
import '../data/storage_data.dart';

class RealtimeService {
  RealtimeService._();
  static final _instance = RealtimeService._();
  static RealtimeService get instance => _instance;

  Future<Storage> fetchFromRemote() async {
    Uri uri = Uri.parse(
      'https://flutter-lilibaby-default-rtdb.firebaseio.com/data.json',
    );

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return Storage.fromJson(response.body);
    } else {
      throw RemoteServerGenericException(
        message: 'Não foi possível conectar-se ao servidor.',
      );
    }
  }

  Future<int> getRemoteVersion() async {
    Uri uri = Uri.parse(
      'https://flutter-lilibaby-default-rtdb.firebaseio.com/version.json',
    );

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return int.tryParse(response.body) ?? 0;
    } else {
      throw RemoteServerGenericException(
        message: 'Não foi possível conectar-se ao servidor.',
      );
    }
  }
}

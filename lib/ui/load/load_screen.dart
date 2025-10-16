import 'package:flutter/material.dart';
import 'package:flutter_lilibaby/services/realtime_service.dart';
import 'package:provider/provider.dart';

import '../../_core/app_routes.dart';
import '../../providers/main_provider.dart';
import '../../services/local_data_service.dart';

class LoadScreen extends StatelessWidget {
  const LoadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 32,
            children: [
              Image.asset('assets/images/logo.webp'),
              SizedBox(
                height: 26,
                child: StreamBuilder(
                  stream: loadData(context),
                  builder: (context, snapshot) {
                    if (snapshot.hasData && snapshot.data != null) {
                      return Text(
                        snapshot.data!.toUpperCase(),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 20),
                      );
                    }
                    return Container();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Stream<String> loadData(BuildContext context) async* {
    MainProvider mainController = context.read<MainProvider>();

    yield "Verificando dados";
    await Future.delayed(Duration(seconds: 1));

    int remoteVersion = await RealtimeService.instance.getRemoteVersion();
    int localVersion = await LocalDataService.instance.fetchLocalVersion();

    bool needToUpdate = (localVersion < remoteVersion);

    if (needToUpdate) {
      yield "Baixando dados da nuvem";
      await Future.delayed(Duration(seconds: 1));

      await mainController.fillFromRemote(remoteVersion);
    } else {
      yield "Lendo dados locais";
      await Future.delayed(Duration(seconds: 1));

      await mainController.fillFromLocal();
    }

    yield "Carregando histórico";
    await Future.delayed(Duration(seconds: 1));

    await mainController.onInitialize();

    yield 'Iniciando';
    await Future.delayed(Duration(seconds: 1));

    if (!context.mounted) return;
    Navigator.pushReplacementNamed(context, AppRoutes.home);
  }
}

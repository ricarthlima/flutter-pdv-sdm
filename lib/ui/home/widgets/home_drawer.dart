import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../../providers/main_provider.dart';
import '../../../services/local_data_service.dart';
import '../../_core/snackbars.dart';
import 'package:provider/provider.dart';

import '../../../_core/helpers/export_import_json_file.dart';
import '../../_core/widgets/iconed_widget.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final mainProvider = context.watch<MainProvider>();

    return Drawer(
      width: 500,
      child: Padding(
        padding: const EdgeInsets.only(top: 24, right: 16, left: 16, bottom: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 16,
                  children: [
                    Image.asset(
                      'assets/images/logo-brown.png',
                      height: 100,
                    ),
                    Text(
                      "Gerenciamento de dados",
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    ListTile(
                      leading: Icon(Icons.list),
                      title: Text("Gerenciar produtos"),
                      dense: true,
                      onTap: () {
                        //TODO: Gerenciar produtos junto ao Firebase
                        showWipSnackbar(context);
                      },
                    ),
                    ListTile(
                      leading: Icon(Icons.person),
                      title: Text("Ver dados dos clientes"),
                      dense: true,
                      onTap: () {
                        //TODO: Tela de dados dos clientes
                        showWipSnackbar(context);
                      },
                    ),
                    ListTile(
                      leading: Icon(Icons.upload),
                      title: Text("Exportar dados"),
                      dense: true,
                      onTap: () {
                        mainProvider.exportAllData();
                      },
                    ),
                    ListTile(
                      leading: Icon(Icons.download),
                      title: Text("Importar dados"),
                      dense: true,
                      onTap: () async {
                        String? result = await pickAndReadJson();
                        if (result != null) {
                          mainProvider.importAllData(result);
                        }
                      },
                    ),
                    Divider(),
                    //TODO: Comportamentos aqui
                    Text(
                      "Informações úteis",
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    IconedWidget(
                      icon: Icon(Icons.cloud),
                      child: SelectableText.rich(
                        TextSpan(text: "www.sonhosdamamae.com.br"),
                      ),
                    ),
                    IconedWidget(
                      icon: Icon(Icons.phone),
                      child: SelectableText.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: "WhatsApp: ",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            TextSpan(text: "(11) 98559-9797"),
                          ],
                        ),
                      ),
                    ),
                    IconedWidget(
                      icon: Icon(Icons.place),
                      child: SelectableText.rich(
                        TextSpan(
                            text:
                                "Rua Maria Marcolina, 351 - Brás - São Paulo"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Row(
              children: [
                FutureBuilder(
                  future: PackageInfo.fromPlatform(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.done &&
                        snapshot.hasData) {
                      return Text(snapshot.data!.version);
                    }
                    return SizedBox();
                  },
                ),
                Text(" - "),
                FutureBuilder(
                  future: LocalDataService.instance.fetchLocalVersion(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.done &&
                        snapshot.hasData) {
                      return Text(snapshot.data!.toString());
                    }
                    return SizedBox();
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

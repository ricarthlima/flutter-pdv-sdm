import 'package:flutter/material.dart';
import 'package:flutter_lilibaby/ui/_core/app_colors.dart';
import 'package:flutter_lilibaby/ui/home/dialogs/upinsert_item_dialog.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../_core/helpers/export_import_json_file.dart';
import '../../../../providers/main_provider.dart';
import '../../../_core/snackbars.dart';

Future<void> showSettingsDialog(BuildContext context) {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(child: SizedBox(width: 600, child: SettingsPage()));
    },
  );
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  static const myTabs = <Tab>[
    Tab(text: "Gerenciar produtos"),
    Tab(text: "Gerenciar dados"),
  ];

  @override
  void initState() {
    _tabController = TabController(vsync: this, length: myTabs.length);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final mainProvider = context.watch<MainProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text("Configurações"),
        centerTitle: true,
        bottom: TabBar(controller: _tabController, tabs: myTabs),
      ),
      body: TabBarView(controller: _tabController, children: [
        _buildProducts(context, mainProvider),
        _buildData(context, mainProvider),
      ]),
    );
  }

  Widget _buildProducts(BuildContext context, MainProvider mainProvider) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          Text(
            "Atualize a base de dados",
            style: Theme.of(context).textTheme.titleSmall,
          ),
          ListTile(
            leading: Icon(Icons.download),
            title: Text("Atualizar base de dados"),
            onTap: () async {
              String? result = await pickAndReadCsv();
              if (result != null) {
                mainProvider.addStorageFromCsv(result);
              }
            },
          ),
          Divider(),
          Text(
            "Escolha uma base de dados",
            style: Theme.of(context).textTheme.titleSmall,
          ),
          Expanded(
              child: SingleChildScrollView(
            child: Column(
              children: mainProvider.listStorageSorted.map((storage) {
                return Container(
                  decoration: BoxDecoration(
                      border: Border.all(
                          width: 2,
                          color: storage.version == mainProvider.currentVersion
                              ? AppColors.main
                              : Colors.transparent)),
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                  child: ListTile(
                    title: Text(DateFormat('dd/MM/yyyy - HH:mm')
                        .format(storage.createdAt)),
                    subtitle: Text("Versão: ${storage.version}"),
                    contentPadding: EdgeInsets.zero,
                    trailing: IconButton(
                        onPressed: () {
                          showUpinsertItemDialog(context,
                              storageVersion: storage.version);
                        },
                        tooltip: "Visualizar",
                        icon: Icon(Icons.visibility)),
                    onTap: () {
                      mainProvider.changeStorage(storage);
                    },
                  ),
                );
              }).toList(),
            ),
          ))
        ],
      ),
    );
  }

  Widget _buildData(BuildContext context, MainProvider mainProvider) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Gerenciamento de dados",
            style: Theme.of(context).textTheme.titleSmall,
          ),
          ListTile(
            leading: Icon(Icons.list),
            title: Text("Gerenciar produtos"),
            onTap: () {
              //TODO: Gerenciar produtos junto ao Firebase
              showWipSnackbar(context);
            },
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text("Ver dados dos clientes"),
            onTap: () {
              //TODO: Tela de dados dos clientes
              showWipSnackbar(context);
            },
          ),
          ListTile(
            leading: Icon(Icons.upload),
            title: Text("Exportar dados"),
            onTap: () {
              mainProvider.exportAllData();
            },
          ),
          ListTile(
            leading: Icon(Icons.download),
            title: Text("Importar dados"),
            onTap: () async {
              String? result = await pickAndReadJson();
              if (result != null) {
                mainProvider.importAllData(result);
              }
            },
          ),
        ],
      ),
    );
  }
}

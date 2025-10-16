import 'package:flutter/material.dart';

import '../../_core/widgets/iconed_widget.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 500,
      child: Padding(
        padding: const EdgeInsets.only(top: 24, right: 16, left: 16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              Image.asset('assets/images/logo.webp'),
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
                },
              ),
              ListTile(
                leading: Icon(Icons.person),
                title: Text("Ver dados dos clientes"),
                dense: true,
                onTap: () {
                  //TODO: Tela de dados dos clientes
                },
              ),
              ListTile(
                leading: Icon(Icons.upload),
                title: Text("Exportar dados"),
                dense: true,
              ),
              ListTile(
                leading: Icon(Icons.download),
                title: Text("Importar dados dados"),
                dense: true,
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
                  TextSpan(text: "Rua Maria Marcolina, 351 - Brás - São Paulo"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

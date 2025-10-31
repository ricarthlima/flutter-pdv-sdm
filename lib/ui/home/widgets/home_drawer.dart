import 'package:flutter/material.dart';
import 'package:flutter_lilibaby/ui/settings/presentation/pages/settings_page.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../../services/local_data_service.dart';

import '../../_core/widgets/iconed_widget.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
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
                    ListTile(
                      leading: Icon(Icons.settings),
                      title: Text("Configurações"),
                      onTap: () {
                        showSettingsDialog(context);
                      },
                    ),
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

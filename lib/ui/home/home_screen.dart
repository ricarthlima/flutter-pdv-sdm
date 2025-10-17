import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/order.dart';
import '../../providers/main_provider.dart';
import '../_core/app_colors.dart';
import 'dialogs/upinsert_order_dialog.dart';
import 'widgets/home_drawer.dart';
import 'widgets/home_list_item_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<FormState> _searchKey = GlobalKey<FormState>();
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final mainController = context.watch<MainProvider>();

    return Scaffold(
      appBar: AppBar(title: Text("Ponto de Venda")),
      drawer: HomeDrawer(),
      floatingActionButton: FloatingActionButton(
        tooltip: "Adicionar pedido",
        onPressed: () {
          showUpinsertOrderDialog(context);
        },
        child: Icon(Icons.add, size: 32),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Form(
                    key: _searchKey,
                    child: TextFormField(
                      controller: searchController,
                      decoration: InputDecoration(
                        label: Text(
                          "Pesquisar por produto, cliente, CPF ou ID do pedido",
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.length < 5) {
                          return "Insira mais caracteres.";
                        }
                        return null;
                      },
                      onChanged: (value) {
                        if (value.isEmpty) {
                          cleanSearch();
                        }
                      },
                      onFieldSubmitted: (value) {
                        search();
                      },
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    search();
                  },
                  iconSize: 40,
                  tooltip: "Pesquisar",
                  icon: Icon(Icons.search),
                ),
                IconButton(
                  onPressed: () {
                    cleanSearch();
                  },
                  tooltip: "Limpar pesquisa",
                  iconSize: 40,
                  icon: Icon(Icons.close),
                ),
              ],
            ),
            Expanded(
              child: (mainController.homeSearch != null)
                  ? (mainController.listOrderSearch.isEmpty)
                      ? Center(child: Text("Nenhum pedido encontrado."))
                      : ListView.builder(
                          itemCount: mainController.listOrderSearch.length,
                          itemBuilder: (context, index) {
                            OrderModel orderModel =
                                mainController.listOrderSearch[index];
                            return Container(
                              color: index % 2 == 0
                                  ? Colors.transparent
                                  : AppColors.main.withAlpha(15),
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: HomeListItemWidget(
                                orderModel: orderModel,
                              ),
                            );
                          },
                        )
                  : (mainController.listOrder.isEmpty)
                      ? Center(
                          child: Text("Ainda nenhum pedido, vamos adicionar!"))
                      : ListView.builder(
                          itemCount: mainController.currentListCount,
                          itemBuilder: (context, index) {
                            OrderModel orderModel = mainController
                                .listOrder[mainController.indexPage + index];
                            return Container(
                              color: index % 2 == 0
                                  ? Colors.transparent
                                  : AppColors.main.withAlpha(15),
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: HomeListItemWidget(orderModel: orderModel),
                            );
                          },
                        ),
            ),
            if (mainController.homeSearch == null)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: (mainController.currentHomePage > 0)
                        ? () {
                            mainController.firstPage();
                          }
                        : null,
                    icon: Icon(Icons.keyboard_double_arrow_left),
                  ),
                  IconButton(
                    onPressed: (mainController.currentHomePage > 0)
                        ? () {
                            mainController.backHomePage();
                          }
                        : null,
                    icon: Icon(Icons.arrow_back_ios),
                  ),
                  Text(
                    "${mainController.currentHomePage + 1} de ${mainController.totalHomePages}",
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  IconButton(
                    onPressed: (mainController.currentHomePage + 1 <
                            mainController.totalHomePages)
                        ? () {
                            mainController.nextHomePage();
                          }
                        : null,
                    icon: Icon(Icons.arrow_forward_ios),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  void search() {
    final mainProvider = context.read<MainProvider>();
    if (_searchKey.currentState!.validate()) {
      mainProvider.homeSearch = searchController.text;
      mainProvider.filterOrdersByQuery();
    }
  }

  void cleanSearch() {
    context.read<MainProvider>().homeSearch = null;
  }
}

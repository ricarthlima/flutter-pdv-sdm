import 'dart:math';

import 'package:brasil_fields/brasil_fields.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../models/address.dart';
import '../../../models/person_client.dart';
import '../../../providers/main_provider.dart';
import '../../_core/dimensions.dart';
import '../widgets/address_form_fields.dart';

Future<PersonClient?> showSearchAddPersonDialog(
  BuildContext context, {
  PersonClient? personEdit,
}) {
  return showDialog<PersonClient?>(
    context: context,
    builder: (context) {
      return Dialog(child: _SearchAddPersonDialog(personEdit: personEdit));
    },
  );
}

class _SearchAddPersonDialog extends StatefulWidget {
  final PersonClient? personEdit;
  const _SearchAddPersonDialog({this.personEdit});

  @override
  State<_SearchAddPersonDialog> createState() => __SearchAddPersonDialogState();
}

class __SearchAddPersonDialogState extends State<_SearchAddPersonDialog> {
  final TextEditingController _searchCpfController = TextEditingController();
  final GlobalKey<FormState> _searchFormKey = GlobalKey<FormState>();

  bool isSearching = false;
  PersonClient? searchPersonClient;

  final GlobalKey<FormState> _personFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _addressFormKey = GlobalKey<FormState>();

  final _cpfController = TextEditingController();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _whatsController = TextEditingController();
  final _phoneController = TextEditingController();

  final _cepController = TextEditingController();
  final _addressController = TextEditingController();
  final _numberController = TextEditingController();
  final _complementController = TextEditingController();
  final _neighborController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.personEdit != null) {
        updateFromSearch(widget.personEdit!);
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final mainProvider = context.watch<MainProvider>();

    return SizedBox(
      width: min(650, width(context)),
      child: Scaffold(
        appBar: AppBar(title: Text("Buscar ou cadastrar cliente")),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Flexible(
                flex: 2,
                child: Form(
                  key: _searchFormKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _searchCpfController,
                        keyboardType: TextInputType.number,
                        maxLength: 14,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          CpfInputFormatter(),
                        ],
                        decoration: InputDecoration(
                          labelText: 'Buscar por CPF',
                          hintText: 'Digite o CPF',
                          counterText: '',
                          prefixIcon: const Icon(Icons.badge),
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.search),
                            onPressed: () {
                              _submitSearch(mainProvider);
                            },
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: BorderSide(
                              color: Theme.of(
                                context,
                              ).primaryColor, // Cor primária no foco
                              width: 2.0,
                            ),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'O campo CPF não pode ser vazio.';
                          }

                          if (!UtilBrasilFields.isCPFValido(value)) {
                            return 'CPF inválido. Verifique os números.';
                          }
                          return null;
                        },
                        onFieldSubmitted: (_) => _submitSearch(mainProvider),
                      ),
                      (searchPersonClient == null)
                          ? Expanded(
                              child: Center(
                                child: (isSearching)
                                    ? CircularProgressIndicator()
                                    : Text(
                                        "Nenhuma pessoa encontrada.",
                                        style: Theme.of(
                                          context,
                                        ).textTheme.labelLarge,
                                      ),
                              ),
                            )
                          : ListTile(
                              onTap: () =>
                                  updateFromSearch(searchPersonClient!),
                              leading: Icon(Icons.person),
                              title: Text(searchPersonClient!.name),
                              subtitle: Text(searchPersonClient!.cpf),
                            ),
                    ],
                  ),
                ),
              ),
              Row(
                spacing: 16,
                children: [
                  Flexible(child: Divider()),
                  Text("ou cadastre:"),
                  Flexible(child: Divider()),
                ],
              ),
              Flexible(
                flex: 7,
                child: Form(
                  key: _personFormKey,
                  child: SingleChildScrollView(
                    padding: EdgeInsets.only(right: 16),
                    child: Column(
                      spacing: 16,
                      children: [
                        SizedBox(),
                        TextFormField(
                          controller: _cpfController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.badge_outlined),
                            labelText: 'CPF*',
                            hintText: 'Digite o CPF',
                            counterText: '',
                          ),
                          maxLength: 14,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            CpfInputFormatter(),
                          ],
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'O campo CPF não pode ser vazio.';
                            }

                            if (!UtilBrasilFields.isCPFValido(value)) {
                              return 'CPF inválido. Verifique os números.';
                            }
                            return null;
                          },
                        ),
                        TextFormField(
                          controller: _nameController,
                          keyboardType: TextInputType.name,
                          textCapitalization: TextCapitalization
                              .words, // Capitaliza a primeira letra de cada palavra
                          decoration: InputDecoration(
                            labelText: 'Nome completo*',
                            hintText: 'Digite o nome',
                            prefixIcon: const Icon(Icons.person_outline),
                            errorBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Colors.red,
                                width: 2.0,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'O campo nome é obrigatório.';
                            }
                            if (value.length < 3) {
                              return 'O nome deve ter pelo menos 3 caracteres.';
                            }
                            // Você pode adicionar mais validações aqui, como checar caracteres especiais.
                            return null; // Retorna null se a validação passar
                          },
                        ),
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            labelText: 'E-mail*',
                            hintText: 'exemplo@dominio.com',
                            prefixIcon: const Icon(Icons.email_outlined),
                            errorBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Colors.red,
                                width: 2.0,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Por favor, digite seu e-mail.';
                            }
                            final RegExp emailRegExp = RegExp(
                              r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                            );

                            if (!emailRegExp.hasMatch(value)) {
                              return 'Digite um e-mail válido.';
                            }
                            return null;
                          },
                        ),
                        TextFormField(
                          controller: _whatsController,
                          keyboardType: TextInputType.phone,
                          maxLength: 15,
                          decoration: InputDecoration(
                            labelText: 'WhatsApp*',
                            hintText: '(99) 99999-9999',
                            counterText: '',
                            prefixIcon: const Icon(Icons.phone),
                            errorBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Colors.red,
                                width: 2.0,
                              ),
                            ),
                          ),
                          // Aplica a Máscara do BrasilFields
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            TelefoneInputFormatter(),
                          ],
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'O campo telefone é obrigatório.';
                            }
                            if (value.length < 10) {
                              return 'Telefone inválido. Faltam dígitos.';
                            }
                            return null;
                          },
                        ),
                        TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          maxLength: 15,
                          decoration: InputDecoration(
                            labelText: 'Outro telefone',
                            hintText: '(99) 99999-9999',
                            counterText: '',
                            prefixIcon: const Icon(Icons.phone),
                            errorBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Colors.red,
                                width: 2.0,
                              ),
                            ),
                          ),
                          // Aplica a Máscara do BrasilFields
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            TelefoneInputFormatter(),
                          ],
                          validator: (value) {
                            if (value != null) {
                              if (value.length < 10) {
                                return 'Telefone inválido. Faltam dígitos.';
                              }
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16),
                        AddressFormFields(
                          formKey: _addressFormKey,
                          addressController: _addressController,
                          cepController: _cepController,
                          cityController: _cityController,
                          complementController: _complementController,
                          neighborController: _neighborController,
                          numberController: _numberController,
                          stateController: _stateController,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Column(
                spacing: 16,
                children: [
                  SizedBox(),
                  Divider(),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        onSave();
                      },
                      child: Text("Salvar e selecionar"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submitSearch(MainProvider mainProvider) async {
    setState(() {
      isSearching = true;
    });
    await Future.delayed(Duration(seconds: 1));

    if (_searchFormKey.currentState!.validate()) {
      // Remove a máscara (pontos e traço) para passar apenas os dígitos
      final String rawCpf = UtilBrasilFields.removeCaracteres(
        _searchCpfController.text,
      );

      searchPersonClient = mainProvider.getClientByCPF(rawCpf);
      setState(() {});
    }

    setState(() {
      isSearching = false;
    });
  }

  void onSave() {
    if (_personFormKey.currentState!.validate() &&
        _addressFormKey.currentState!.validate()) {
      PersonClient personClient = PersonClient(
        cpf: UtilBrasilFields.removeCaracteres(_cpfController.text),
        name: _nameController.text,
        phone: [
          _whatsController.text,
          if (_phoneController.text != '') _phoneController.text,
        ],
        email: _emailController.text,
        address: Address(
          address: _addressController.text,
          number: _numberController.text,
          complement: _complementController.text,
          neighbor: _neighborController.text,
          city: _cityController.text,
          state: _stateController.text,
          cep: _cepController.text,
        ),
      );

      final mainProvider = context.read<MainProvider>();

      mainProvider.savePerson(personClient);

      Navigator.pop(context, personClient);
    }
  }

  void updateFromSearch(PersonClient searchPersonClient) {
    _cpfController.text = searchPersonClient.cpf;
    _nameController.text = searchPersonClient.name;
    _emailController.text = searchPersonClient.email;
    _whatsController.text = searchPersonClient.phone.first;
    _phoneController.text =
        searchPersonClient.phone.length == 2 ? searchPersonClient.phone[1] : '';
    _cepController.text = searchPersonClient.address.cep;
    _addressController.text = searchPersonClient.address.address;
    _numberController.text = searchPersonClient.address.number;
    _complementController.text = searchPersonClient.address.complement;
    _neighborController.text = searchPersonClient.address.neighbor;
    _cityController.text = searchPersonClient.address.city;
    _stateController.text = searchPersonClient.address.state;
    setState(() {});
  }
}

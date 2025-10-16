import 'dart:convert';

import 'package:brasil_fields/brasil_fields.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

class AddressFormFields extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController cepController;
  final TextEditingController addressController;
  final TextEditingController numberController;
  final TextEditingController complementController;
  final TextEditingController neighborController;
  final TextEditingController cityController;
  final TextEditingController stateController;

  const AddressFormFields({
    super.key,
    required this.formKey,
    required this.cepController,
    required this.addressController,
    required this.numberController,
    required this.complementController,
    required this.neighborController,
    required this.cityController,
    required this.stateController,
  });

  @override
  State<AddressFormFields> createState() => _AddressFormFieldsState();
}

class _AddressFormFieldsState extends State<AddressFormFields> {
  // bool _isAddressLocked = false;

  // 2. FUNÇÃO MÁGICA DE BUSCA DO CEP
  Future<void> _searchCep(String formattedCep) async {
    // 1. Limpa o CEP para buscar (apenas dígitos)
    final rawCep = UtilBrasilFields.removeCaracteres(formattedCep);
    if (rawCep.length != 8) return; // Não faz nada se não tiver 8 dígitos

    // 2. Monta e faz a requisição à API
    final url = Uri.parse('https://viacep.com.br/ws/$rawCep/json/');

    try {
      final response = await http.get(url);

      // Verifica se a requisição foi bem-sucedida
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // A ViaCEP retorna 'erro: true' se o CEP não for encontrado
        if (data.containsKey('erro') && data['erro'] == true) {
          throw Exception('CEP não encontrado ou inválido.');
        }

        // 3. Preenche os controllers (e atualiza a UI)
        setState(() {
          widget.addressController.text = data['logradouro'] ?? '';
          widget.neighborController.text = data['bairro'] ?? '';
          widget.cityController.text = data['localidade'] ?? '';
          widget.stateController.text = data['uf'] ?? '';

          // Trava a edição nos campos que foram preenchidos
          // _isAddressLocked = true;
        });

        if (!mounted) return;
        FocusScope.of(
          context,
        ).requestFocus(FocusNode()); // Opcional: remove o foco do CEP
        // Você precisaria de um FocusNode dedicado aqui, mas vamos de forma simples por enquanto:
        // FocusScope.of(context).nextFocus(); // Moveria para o próximo campo
      } else {
        throw Exception(
          'Falha ao carregar o endereço. Status: ${response.statusCode}',
        );
      }
    } catch (e) {
      setState(() {
        // _isAddressLocked = false;
      });
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Erro na busca: ${e.toString()}')));
    }
  }

  // Função auxiliar para padronizar o visual dos campos
  InputDecoration _buildInputDecoration({
    required String label,
    required String hint,
    required IconData icon,
    bool counter = true,
    bool isLocked = false,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      counterText: counter ? null : '',
      filled: isLocked, // Fundo cinza se estiver travado
      fillColor: isLocked ? Colors.blueGrey.shade50 : null,
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.red, width: 2.0),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // 1. CEP (CAMPO CHAVE)
          TextFormField(
            controller: widget.cepController,
            keyboardType: TextInputType.number,
            maxLength: 10,
            decoration: _buildInputDecoration(
              label: 'CEP',
              hint: '99999-999',
              icon: Icons.location_on_outlined,
              counter: false,
            ),
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              CepInputFormatter(),
            ],
            validator: (value) {
              if (value == null || value.isEmpty) return 'CEP é obrigatório.';
              if (value.length < 9) return 'CEP inválido.';
              return null;
            },
            // AQUI É A CHAVE: Chama a busca quando o usuário finaliza a digitação
            onFieldSubmitted: _searchCep,
            onChanged: (value) {
              // Se o usuário apagar o CEP, destrava a edição
              if (value == "") return;

              // if (UtilBrasilFields.removeCaracteres(value).length < 8 &&
              //     _isAddressLocked) {
              //   setState(() {
              //     _isAddressLocked = false;
              //   });
              // }

              if (UtilBrasilFields.removeCaracteres(value).length == 8) {
                _searchCep(value);
              }
            },
          ),
          const SizedBox(height: 16),

          // 2. Logradouro (Endereço/Rua) - TRAVADO SE AUTO-PREENCHIDO
          TextFormField(
            controller: widget.addressController,
            textCapitalization: TextCapitalization.words,
            // readOnly: _isAddressLocked, // Não permite edição se for preenchido
            decoration: _buildInputDecoration(
              label: 'Endereço (Rua/Avenida)',
              hint: 'Rua das Flores',
              icon: Icons.home_outlined,
              // isLocked: _isAddressLocked,
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Endereço é obrigatório.';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),

          // 3. Número e Complemento (Usando Row)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // 3.1. Número - FOCO AQUI
              Expanded(
                flex: 1,
                child: TextFormField(
                  controller: widget.numberController,
                  keyboardType: TextInputType.number,
                  decoration: _buildInputDecoration(
                    label: 'Número',
                    hint: '123',
                    icon: Icons.tag,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Número é obrigatório.';
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 16),

              // 3.2. Complemento
              Expanded(
                flex: 2,
                child: TextFormField(
                  controller: widget.complementController,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: _buildInputDecoration(
                    label: 'Complemento (Opcional)',
                    hint: 'Apto 101, Bloco B',
                    icon: Icons.apartment_outlined,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: widget.neighborController,
            textCapitalization: TextCapitalization.words,
            // readOnly: _isAddressLocked,
            decoration: _buildInputDecoration(
              label: 'Bairro',
              hint: 'Centro',
              icon: Icons.location_city_outlined,
              // isLocked: _isAddressLocked,
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Bairro é obrigatório.';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),

          // 5. Cidade e Estado (Usando Row) - TRAVADOS
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // 5.1. Cidade
              Expanded(
                flex: 2,
                child: TextFormField(
                  controller: widget.cityController,
                  textCapitalization: TextCapitalization.words,
                  // readOnly: _isAddressLocked,
                  decoration: _buildInputDecoration(
                    label: 'Cidade',
                    hint: 'Recife',
                    icon: Icons.location_city,
                    // isLocked: _isAddressLocked,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Cidade é obrigatória.';
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 16),

              // 5.2. Estado
              Expanded(
                flex: 1,
                child: TextFormField(
                  controller: widget.stateController,
                  textCapitalization: TextCapitalization.characters,
                  maxLength: 2,
                  // readOnly: _isAddressLocked,
                  decoration: _buildInputDecoration(
                    label: 'Estado',
                    hint: 'PE',
                    icon: Icons.map_outlined,
                    counter: false,
                    // isLocked: _isAddressLocked,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'UF é obrigatória.';
                    }
                    if (value.length != 2) return '2 letras.';
                    return null;
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

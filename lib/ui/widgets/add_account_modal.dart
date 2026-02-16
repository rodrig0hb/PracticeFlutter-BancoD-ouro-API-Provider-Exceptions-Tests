import 'package:flutter/material.dart';
import 'package:flutter_banco_douro/services/account_services.dart';
import 'package:flutter_banco_douro/ui/styles/my_theme.dart';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';

import '../../models/account.dart';

class AddAccountModal extends StatefulWidget {
   final AccountServices accountServices;

  const AddAccountModal({super.key, required this.accountServices});

  @override
  State<AddAccountModal> createState() => _AddAccountModalState();
}

class _AddAccountModalState extends State<AddAccountModal> {
  String accountType = 'Escolha um tipo de conta';

  TextEditingController nameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();

  bool isLoading = false; //false pq inicial n ta carregando, mas pensar nele como true, pois a condição é !isLoading.
  //pensar como um interruptor. 

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      padding: EdgeInsets.only(
        left: 32,
        right: 32,
        top: 32,
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
          const SizedBox(height: 16,),
          Center(
             child: Image.asset(
              "assets/images/icon_add_account.png",
              width: 64,
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            "Adicionar nova conta",
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "Preencha os dados abaixo:",
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          ),
          TextFormField(controller: nameController, decoration: const InputDecoration(label: Text("Nome"))),
          const SizedBox(height: 16),
          TextFormField(controller: lastNameController, decoration: const InputDecoration(label: Text("Último nome"))),
          const SizedBox(height: 16),
          const Text('Tipo de conta'),
          
          DropdownButton<String>(
            value: accountType,
            items: const [
              DropdownMenuItem<String>(
              value: 'STANDARD',
              child: Text('STANDARD'),
            ),
              DropdownMenuItem<String>(
              value: 'GOLD',
              child: Text('GOLD'),
            ),
             DropdownMenuItem<String>(
              value: 'PLATINUM',
              child: Text('PLATINUM'),
            ),
             DropdownMenuItem<String>(
              value: 'BLACK',
              child: Text('BLACK'),
            )],
            onChanged: (value){
              if (value != null) return;
              setState((){
                accountType = value!;
              });
            },
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(child: 
              ElevatedButton(onPressed: (isLoading) ? null : () {
                onButtonCancelClicked();
              },
              child: const Text("Cancelar", style: TextStyle(color: Colors.black),))),
              const SizedBox(height: 16),
              Expanded(child: 
              ElevatedButton(onPressed: () {
                onButtonSendClicked();
              },
              style: const ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(AppColors.orange),
              ),
              child: (isLoading) ? SizedBox(width: 16, height: 16, child: CircularProgressIndicator(color: Colors.white,)) :
              const Text("Adicionar", style: TextStyle(color: Colors.black),))),
            ]
          )
        ],
            ),
      ),
  );
  }
  onButtonCancelClicked() {
    if (!isLoading) {
      Navigator.pop(context);
    }
  }

  onButtonSendClicked() async {
    if (!isLoading) {
      setState(() {
        isLoading = true;
      });
      String name = nameController.text;
      String lastName = lastNameController.text;

      Account account = Account(
        id: const Uuid().v1(),
        name: name,
        lastName: lastName,
        balance: 0.0,
        accountType: accountType,
      );

      await AccountServices(http.Client()).addAccount(account);
      closeModal();
      }
  }
  closeModal() {
    Navigator.pop(context);
  }
}
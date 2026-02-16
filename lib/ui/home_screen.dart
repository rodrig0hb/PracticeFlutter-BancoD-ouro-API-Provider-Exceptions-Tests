import 'package:flutter/material.dart';
import 'package:flutter_banco_douro/services/account_services.dart';
import 'package:flutter_banco_douro/ui/styles/my_theme.dart';
import 'package:flutter_banco_douro/ui/widgets/account_widget.dart';
import 'package:flutter_banco_douro/ui/widgets/add_account_modal.dart';
import '../models/account.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Account>> futureGetAll;
  late AccountServices accountServices;
  @override
  void initState() {
  super.initState();
  accountServices = AccountServices(http.Client());
  futureGetAll = accountServices.getAll();
}

  Future<void> refreshGetAll() async {
    setState((){
    futureGetAll = accountServices.getAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.lightGrey,
        title: const Text('Sistema de Gestão de Contas'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, 'login');
            },
            icon: const Icon(Icons.logout),
            tooltip: 'Sair', key: const Key('logoutButton'),
            )
            ],
          ),
          floatingActionButton: FloatingActionButton(
          onPressed: (){
            showModalBottomSheet(context: context,
            isScrollControlled: true,
            builder: (context){
              return AddAccountModal(accountServices: accountServices);
            });
          },
          backgroundColor: AppColors.orange,
          key: const Key('accountsButton'),
          child: const Icon(Icons.add, color: Colors.black,
          ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: RefreshIndicator(
              onRefresh: refreshGetAll,
              child: FutureBuilder(future: 
              futureGetAll, 
              builder: (context, snapshot){
                switch(snapshot.connectionState){
                  case ConnectionState.none:
                    return Center(child: CircularProgressIndicator());
                  case ConnectionState.waiting:
                    return Center(child: CircularProgressIndicator());
                  case ConnectionState.active:
                    return const Center(child: CircularProgressIndicator());
                  case ConnectionState.done:
                    if(snapshot.hasError){
                      return Center(child: Text('Erro: ${snapshot.error}'));
                    }
                    if(!snapshot.hasData || snapshot.data!.isEmpty || snapshot.data == null){
                      return const Center(child: Text('Nenhuma conta encontrada.'));
                    } else{
                      List<Account> listAccounts = snapshot.data!;
                      return ListView.builder(
                      itemCount: listAccounts.length,
                      itemBuilder: (context, index){
                        return AccountWidget(accountServices: accountServices, account: listAccounts[index]);
                      },
                    );
                }
              }
                },
                ),
            ),
  ),
    );
  }
}
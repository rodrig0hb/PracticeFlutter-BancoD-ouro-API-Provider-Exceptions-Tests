import 'package:flutter/material.dart';
import 'package:flutter_banco_douro/ui/account_screen.dart';
import 'package:flutter_banco_douro/ui/home_screen.dart';
import 'package:flutter_banco_douro/ui/login_screen.dart';
import 'package:flutter_banco_douro/ui/styles/my_theme.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';

import 'models/account.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: const BancoDouroApp(),
    ),
  );
}


class BancoDouroApp extends StatelessWidget {
  const BancoDouroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Banco D'ouro",
      theme: myTheme,
      initialRoute: 'login',
      routes: {
        'login': (context) => const LoginScreen(),
        'home': (context) => const HomeScreen(),
      },
        onGenerateRoute: (settings) {
          if (settings.name == 'account') {
            final account = settings.arguments as Account;
            return MaterialPageRoute(
              builder: (context) {
                return AccountScreen(account: account);
              },
            );
          }
          return null;
        },
    );
  }
}

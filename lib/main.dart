import 'package:flutter/material.dart';

import 'screens/dashboard.dart';
import 'screens/homepage.dart';

void main() {
  runApp(const FinanceApp());
}

class FinanceApp extends StatelessWidget {
  const FinanceApp({super.key});

  //É o widget raiz do app.
  //Extende StatelessWidget, então não guarda estado (nada muda dentro dele sozinho).

  //Responsável por configurar o app todo:
  //MaterialApp (tema, título, rotas, etc.)
  //Define qual é a tela inicial (home: const HomePage()).

  //Pense nele como a “configuração global” do seu app.

  // This widget is the root of your application.
  @override

  Widget build(BuildContext context) {
    return MaterialApp(  //É o container principal do app. Define tema, título, rotas, navegação, etc

      debugShowCheckedModeBanner: false, //Remove a faixa “DEBUG” que aparece no canto da tela durante desenvolvimento
      
      title: 'Finance App', // Define o nome do app, usado em multitarefa ou quando o app é listado no sistema
      
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),

      initialRoute: '/dashboard',  // rota inicial
      routes: {
        '/': (context) => const Homepage(),
        '/dashboard': (context) => const Dashboard(),
      }

    );
  }
}

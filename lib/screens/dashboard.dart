// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

class Dashboard extends StatefulWidget  {
  const Dashboard({super.key});

  @override

  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {

  double entradas = 0.0;
  double saidas = 0.0;
  double saldo = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dashboard',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,

          ),

        ),
        backgroundColor: const Color.fromARGB(255, 184, 30, 211),
        
      ),

      body: Column(
        
       children: [

         Padding(
          padding: const EdgeInsets.all(16.0),
          
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    
            children: [
              
              // Container - Entradas
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 75, 154, 77),
                  borderRadius: BorderRadius.circular(10)
                ),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [

                    const Text(
                      'Entradas',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      'R\$ ${entradas.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                    
                  ],
                ),
              ),
              
              // Container - Saídas 
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 137, 40, 40),
                  borderRadius: BorderRadius.circular(10)
                ),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [

                    const Text(
                      'Saídas',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      'R\$ ${entradas.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                    
                  ],
                ),
              )

            ],

          ),

        ),

        const Divider(),


       ],

      )

    );
  }

}
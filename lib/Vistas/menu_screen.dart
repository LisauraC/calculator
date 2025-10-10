import 'package:flutter/material.dart';
import 'package:calculadora_simple/Vistas/CalculadoraSimple.dart';
import 'package:calculadora_simple/Vistas/CalculadoraFinanciera.dart';

class MenuScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Menú Principal')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CalculadoraScreen()),
                  );
                },
                child: Text('Calculadora Simple'),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CalculadoraFinancieraScreen()),
                  );
                },
                child: Text('Calculadora Financiera'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
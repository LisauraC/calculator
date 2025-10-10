import 'package:flutter/material.dart';
import 'dart:math';

class CalculadoraFinancieraScreen extends StatefulWidget {
  @override
  _CalculadoraFinancieraScreenState createState() => _CalculadoraFinancieraScreenState();
}

class _CalculadoraFinancieraScreenState extends State<CalculadoraFinancieraScreen> {
  final TextEditingController _capitalController = TextEditingController();
  final TextEditingController _tasaController = TextEditingController();
  final TextEditingController _tiempoController = TextEditingController();
  String _resultado = '';

  void _calcularInteresSimple() {
    final capital = double.tryParse(_capitalController.text);
    final tasa = double.tryParse(_tasaController.text);
    final tiempo = double.tryParse(_tiempoController.text);

    if (capital == null || tasa == null || tiempo == null) {
      setState(() {
        _resultado = 'Ingresa valores válidos';
      });
      return;
    }

    final interes = capital * (tasa / 100) * tiempo;
    setState(() {
      _resultado = 'Interés simple: \L${interes.toStringAsFixed(2)}';
    });
  }

  void _calcularInteresCompuesto() {
    final capital = double.tryParse(_capitalController.text);
    final tasa = double.tryParse(_tasaController.text);
    final tiempo = double.tryParse(_tiempoController.text);

    if (capital == null || tasa == null || tiempo == null) {
      setState(() {
        _resultado = 'Ingresa valores válidos';
      });
      return;
    }

    final monto = capital * (pow(1 + (tasa / 100), tiempo));
    setState(() {
      _resultado = 'Monto con interés compuesto: \L${monto.toStringAsFixed(2)}';
    });
  }

  void _borrarDatos() {
    setState(() {
      _capitalController.clear();
      _tasaController.clear();
      _tiempoController.clear();
      _resultado = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Calculadora Financiera')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              _buildTextField(_capitalController, 'Capital'),
              SizedBox(height: 16),
              _buildTextField(_tasaController, 'Tasa de interés (%)'),
              SizedBox(height: 16),
              _buildTextField(_tiempoController, 'Tiempo (años)'),
              SizedBox(height: 24),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  _buildButton('Interés Simple', _calcularInteresSimple),
                  _buildButton('Interés Compuesto', _calcularInteresCompuesto),
                  _buildButton('Borrar', _borrarDatos),
                ],
              ),
              SizedBox(height: 30),
              Text(
                _resultado,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }

  Widget _buildButton(String label, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[700],
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)), // cuadrado
      ),
      child: Text(label),
    );
  }
}
import 'package:flutter/material.dart';

class CalculadoraScreen extends StatefulWidget {
  @override
  _CalculadoraScreenState createState() => _CalculadoraScreenState();
}

class _CalculadoraScreenState extends State<CalculadoraScreen> {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  String _resultado = '';

  void _calcular(String operacion) {
    final num1 = double.tryParse(_controller1.text);
    final num2 = double.tryParse(_controller2.text);

    if (num1 == null || num2 == null) {
      setState(() {
        _resultado = 'Ingresa números válidos';
      });
      return;
    }

    double res;
    switch (operacion) {
      case '+': res = num1 + num2; break;
      case '-': res = num1 - num2; break;
      case '*': res = num1 * num2; break;
      case '/':
        if (num2 == 0) {
          setState(() {
            _resultado = 'No se puede dividir entre cero';
          });
          return;
        }
        res = num1 / num2;
        break;
      default: res = 0;
    }

    setState(() {
      _resultado = 'Resultado: $res';
    });
  }

  void _borrarDatos() {
    setState(() {
      _controller1.clear();
      _controller2.clear();
      _resultado = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Calculadora Simple')),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildTextField(_controller1, 'Número 1'),
                SizedBox(height: 16),
                _buildTextField(_controller2, 'Número 2'),
                SizedBox(height: 24),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    _buildButton('+', Colors.green),
                    _buildButton('-', Colors.orange),
                    _buildButton('*', Colors.blue),
                    _buildButton('/', Colors.purple),
                    ElevatedButton(
                      onPressed: _borrarDatos,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                      child: Text('Borrar datos'),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Text(
                  _resultado,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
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

  Widget _buildButton(String label, Color backgroundColor, {Color textColor = Colors.white}) {
    return ElevatedButton(
      onPressed: () => _calcular(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[700], // fondo gris
        foregroundColor: textColor,        // color del texto
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)), // bordes cuadrados
      ),
      child: Text(label, style: TextStyle(fontSize: 18)),
    );
  }
}
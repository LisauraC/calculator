import 'package:flutter/material.dart';

void main() => runApp(CalculadoraApp());

class CalculadoraApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora Simple',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: Colors.grey[100],
        textTheme: TextTheme(bodyMedium: TextStyle(fontSize: 18)),
      ),
      home: CalculadoraScreen(),
    );
  }
}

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
      appBar: AppBar(title: Text('Calculadora Estilizada')),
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
        backgroundColor: backgroundColor,     // Color de fondo del botón
        foregroundColor: textColor,           // Color del texto del botón
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
      child: Text(label, style: TextStyle(fontSize: 18)),
    );
  }
}
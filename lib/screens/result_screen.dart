import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  
  final double imcResult;

  const ResultScreen({super.key, required this.imcResult});

  String get _classification {
    if (imcResult < 18.5) {
      return 'Abaixo do peso';
    } else if (imcResult < 24.9) {
      return 'Peso normal';
    } else if (imcResult < 29.9) {
      return 'Sobrepeso';
    } else if (imcResult < 34.9) {
      return 'Obesidade Grau I';
    } else if (imcResult < 39.9) {
      return 'Obesidade Grau II';
    } else {
      return 'Obesidade Grau III (Mórbida)';
    }
  }

  Color get _classificationColor {
    if (imcResult < 18.5) {
      return Colors.blue; // Abaixo do peso
    } else if (imcResult < 24.9) {
      return Colors.green; // Normal
    } else if (imcResult < 29.9) {
      return Colors.orange; // Sobrepeso
    } else {
      return Colors.red; // Todos os tipos de obesidade
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Seu Resultado'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              
              const Text(
                'Seu IMC é:',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24),
              ),
              
              const SizedBox(height: 10),

              Text(
                imcResult.toStringAsFixed(1),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                _classification,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: _classificationColor,
                ),
              ),

              const SizedBox(height: 40),

              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                child: const Text('Calcular Novamente'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('O que é IMC?'),
        centerTitle: true,
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            Text(
              'Índice de Massa Corporal (IMC)',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            SizedBox(height: 16),

            Text(
              'O IMC é um cálculo simples que permite avaliar se a pessoa está dentro do peso que é considerado ideal para a sua altura.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            
            SizedBox(height: 24),

            Text(
              'Como é calculado?',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            SizedBox(height: 16),

            Text(
              'O cálculo é feito dividindo o peso (em kg) pela altura (em metros) ao quadrado.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),

            SizedBox(height: 32),

            Center(
              child: Text(
                'App desenvolvido por Lucas Campestrini',
                style: TextStyle(
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                  color: Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
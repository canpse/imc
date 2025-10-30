import 'package:flutter/material.dart';
import 'package:historiaemagia/models/imc_record.dart';
import 'package:historiaemagia/providers/theme_provider.dart';
import 'package:historiaemagia/screens/history_screen.dart';
import 'package:historiaemagia/screens/info_screen.dart';
import 'package:historiaemagia/services/database_helper.dart';
import 'package:provider/provider.dart';

import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  String _getClassification(double imcResult) {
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

  void _calculateAndNavigate() async{
    final double? height = double.tryParse(
      _heightController.text.replaceAll(',', '.'),
    );
    final double? weight = double.tryParse(
      _weightController.text.replaceAll(',', '.'),
    );

    if (height == null || height <= 0 || weight == null || weight <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Por favor, insira valores válidos para peso e altura.',
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final double imc = weight / (height * height);
    final String classification = _getClassification(imc);
    final String date = DateTime.now().toIso8601String();

    final record = ImcRecord(
      imc: imc,
      classification: classification,
      date: date,
    );
    try {
      await DatabaseHelper.instance.insert(record);
    } catch (e) {
      print("Erro ao salvar no sqflite: $e");
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ResultScreen(imcResult: imc)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de IMC'),
        centerTitle: true,
        actions: [
          Switch(
            // 5. O valor do switch é baseado no tema atual
            value: themeProvider.themeMode == ThemeMode.dark,

            // 6. Quando o switch é clicado, chama a função do provider
            onChanged: (isDark) {
              // 'listen: false' é importante dentro de callbacks
              // Estamos apenas "chamando" a função, não "ouvindo"
              Provider.of<ThemeProvider>(
                context,
                listen: false,
              ).toggleTheme(isDark);
            },
          ),
          IconButton(
            icon: const Icon(Icons.info_outline), // Ícone de informação
            onPressed: () {
              // Navega para a InfoScreen
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const InfoScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.history), // Ícone de histórico
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HistoryScreen(),
                ),
              );
            },
          ),
        ],
      ),
      
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _heightController,
              decoration: const InputDecoration(
                labelText: 'Altura (ex: 1.75)',
                hintText: 'Digite sua altura em metros',
                border: OutlineInputBorder(),
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: _weightController,
              decoration: const InputDecoration(
                labelText: 'Peso (ex: 70.5)',
                hintText: 'Digite seu peso em kg',
                border: OutlineInputBorder(),
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),

            const SizedBox(height: 32),

            ElevatedButton(
              onPressed: _calculateAndNavigate,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                textStyle: const TextStyle(fontSize: 18),
              ),
              child: const Text('Calcular'),
            ),
          ],
        ),
      ),
    );
  }
}

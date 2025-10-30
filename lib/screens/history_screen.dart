import 'package:flutter/material.dart';
import '../models/imc_record.dart';
import '../services/database_helper.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<ImcRecord> _historyList = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    setState(() {
      _isLoading = true;
    });

    final data = await DatabaseHelper.instance.queryAllRows();

    setState(() {
      _historyList = data;
      _isLoading = false;
    });
  }

  Future<void> _deleteItem(int id) async {
    await DatabaseHelper.instance.delete(id);
    _loadHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Histórico de IMC'), centerTitle: true),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _historyList.isEmpty
          ? const Center(child: Text('Nenhum histórico encontrado.'))
          : ListView.builder(
              itemCount: _historyList.length,
              itemBuilder: (context, index) {
                final record = _historyList[index];
                final date = DateTime.parse(record.date);

                final formattedDate =
                    "${date.day.toString().padLeft(2, '0')}/"
                    "${date.month.toString().padLeft(2, '0')}/"
                    "${date.year} às "
                    "${date.hour.toString().padLeft(2, '0')}:"
                    "${date.minute.toString().padLeft(2, '0')}";

                return ListTile(
                  title: Text(
                    'IMC: ${record.imc.toStringAsFixed(1)}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('${record.classification}\n$formattedDate'),
                  isThreeLine: true,
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      if (record.id != null) {
                        _deleteItem(record.id!);
                      }
                    },
                  ),
                );
              },
            ),
    );
  }
}

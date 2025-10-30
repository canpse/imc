import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import '../models/imc_record.dart';

class DatabaseHelper {
  // 1. Definições do Banco e Tabela
  static const _databaseName = "ImcDatabase.db";
  static const _databaseVersion = 1;
  static const table = 'imc_history';
  
  // 2. Definições das Colunas
  static const columnId = 'id';
  static const columnImc = 'imc';
  static const columnClassification = 'classification';
  static const columnDate = 'date';

  // 3. Padrão Singleton: garante que só teremos UMA instância do banco
  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // 4. Inicializa o banco (cria o arquivo .db)
  _initDatabase() async {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, _databaseName);
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate, // Será executado na PRIMEIRA vez que o DB for criado
    );
  }

  // 5. O comando SQL para criar a tabela
  Future _onCreate(Database db, int version) async {
    await db.execute('''
          CREATE TABLE $table (
            $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
            $columnImc REAL NOT NULL,
            $columnClassification TEXT NOT NULL,
            $columnDate TEXT NOT NULL
          )
          ''');
  }

  // --- Nossas funções CRUD (Create, Read, Update, Delete) ---

  // CREATE (Inserir)
  Future<int> insert(ImcRecord record) async {
    Database db = await instance.database;
    // O 'id' é gerenciado pelo toMap, que será nulo
    // e o DB vai gerar um por causa do AUTOINCREMENT
    return await db.insert(table, record.toMap()..remove('id'));
  }

  // READ (Query)
  Future<List<ImcRecord>> queryAllRows() async {
    Database db = await instance.database;
    final maps = await db.query(table, orderBy: "$columnId DESC"); // Pega os mais novos
    
    if (maps.isEmpty) {
      return [];
    }

    // Converte a lista de Maps em uma lista de ImcRecords
    return List.generate(maps.length, (i) {
      return ImcRecord.fromMap(maps[i]);
    });
  }

  // DELETE
  Future<int> delete(int id) async {
    Database db = await instance.database;
    return await db.delete(
      table,
      where: '$columnId = ?', // '?' é um placeholder
      whereArgs: [id], // O valor do placeholder
    );
  }
}
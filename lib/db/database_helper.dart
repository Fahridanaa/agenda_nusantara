import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/task_model.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'agenda_nusantara.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE tasks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT,
        due_date TEXT NOT NULL,
        category TEXT NOT NULL,
        is_done INTEGER DEFAULT 0,
        completed_at TEXT
      )
    ''');
  }

  Future<int> insertTask(Task task) async {
    final db = await database;
    return await db.insert('tasks', task.toMap());
  }

  Future<List<Task>> getAllTasks() async {
    final db = await database;
    final maps = await db.query('tasks', orderBy: 'is_done ASC, id DESC');
    return maps.map((map) => Task.fromMap(map)).toList();
  }

  Future<List<Task>> getTasksByCategory(String category) async {
    final db = await database;
    final maps = await db.query(
      'tasks',
      where: 'category = ?',
      whereArgs: [category],
      orderBy: 'is_done ASC, id DESC',
    );
    return maps.map((map) => Task.fromMap(map)).toList();
  }

  Future<int> updateTask(Task task) async {
    final db = await database;
    return await db.update(
      'tasks',
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  Future<int> deleteTask(int id) async {
    final db = await database;
    return await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> getDoneCount() async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM tasks WHERE is_done = 1',
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> getUndoneCount() async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM tasks WHERE is_done = 0',
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<Map<String, int>> getTasksCompletedPerDay() async {
    final db = await database;
    final result = await db.rawQuery('''
      SELECT DATE(completed_at) as day, COUNT(*) as count
      FROM tasks
      WHERE is_done = 1 AND completed_at IS NOT NULL
        AND completed_at >= DATE('now', '-6 days')
      GROUP BY DATE(completed_at)
      ORDER BY day ASC
    ''');

    final Map<String, int> data = {};
    for (final row in result) {
      data[row['day'] as String] = row['count'] as int;
    }
    return data;
  }
}

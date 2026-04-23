import 'package:foojo_app/features/data/models/meal_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class Dbhelper {
  static final Dbhelper instance = Dbhelper();
  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDatabase();
    return _db!;
  }

  static Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'meals.db');

    return await openDatabase(path, version: 1, onCreate: _onDatabaseCreate);
  }

  static Future<void> _onDatabaseCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE meals (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        imageURL TEXT,
        name TEXT,
        description TEXT,
        rate REAL
      )
    ''');
  }

  Future<int> insertMeal(MealModel meal) async {
    final db = await database;
    return db.insert('meals', meal.toMap());
  }

  Future<List<MealModel>> getMeals() async {
    final db = await database;
    List<Map<String, dynamic>> mealsJson = await db.query('meals');
    return mealsJson.map((mealMap) => MealModel.fromMap(mealMap)).toList();
  }

  Future<void> closeDatabase() async {
    if (_db != null && _db!.isOpen) {
      await _db!.close();
      _db = null;
    }
  }

  Future<void> deleteAllMeals()
  async{
    final db = await database;
    await db.delete('meals');

  }
}

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  static Database? database;
  static Future<void> createDbTable() async {
    if (database == null) {
      var dbpath = await getDatabasesPath();
      var dbName = join(dbpath, "myDb.db");
     database=await openDatabase(
        dbName,
        version: 1,
        onCreate: (db, version) async {
          await db.execute(
            "CREATE TABLE student(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, email TEXT, password TEXT,address TEXT)",
          );
        },
      );
    }return null;
  }
 static insertData(Map<String,dynamic>data) async {
    await createDbTable();
    return database!.insert("student",data);
  }
 static Future<List<Map<String,dynamic>>?>viewData() async {
    await createDbTable();
    return database!.query("student");
  }
  static updateData(int id,Map<String,dynamic>data)async{
    await createDbTable();
    return database?.update("student", data,where: "id=?",whereArgs: [id]);
  }
  static deleteData(int id) async {
    await createDbTable();
    return database?.delete("student",where:"id=?" ,whereArgs:[id] );
  }
}

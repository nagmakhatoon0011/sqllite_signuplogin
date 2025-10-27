import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper {
  static Database?  database;

  static Future<Database?>  getDatabase()async{
    if(database==null){
      final dbPath= await getDatabasesPath();
      final dbPathName= join(dbPath,"UserDetails.db");
      database= await openDatabase(dbPathName,version: 1,onCreate: (db, version) {
        db.execute("CREATE TABLE users (id INTEGER PRIMARY KEY AUTOINCREMENT,name TEXT,email TEXT,password TEXT)");
      },
      );
    }
    return database;

  }
  //signup / register / insert
  static Future<int?> insertData(Map<String,dynamic>data)async{
    var db = await getDatabase();
    var id =await db?.insert("users",data);
    return id;
  }
  // matchData/ login
  static Future<List<Map<String, Object?>>?> matchData(String email,String password)async{
    var db=await getDatabase();
    var oldUser=db?.query("users",where: "email=? And password=?",whereArgs: [email,password]);
    return oldUser;
  }
}

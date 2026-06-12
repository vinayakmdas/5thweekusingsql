import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';


class DatabaseConnection {
  Future<Database> setDatabase() async {
    var directory = await getApplicationDocumentsDirectory();
    var path = join(directory.path, 'db_crud.db');
    var database = await openDatabase(path, version: 1, onCreate: _createDatabase,
     onUpgrade: _newcoloum
    );
    
    return database;
  }

  Future<void> _createDatabase(Database database, int version) async {
    await database.execute('''
      CREATE TABLE users (id INTEGER PRIMARY KEY,studentname TEXT, contact TEXT,  email TEXT,  password TEXT, photo TEXT)''' );
      
     
  
     print('Database created successfully');

    
  }  
  Future<void>_newcoloum ( Database database, int oldversion, int newverion)async{

    if( oldversion<2){
      await database.execute('''
  ALTER TABLE CREATE user COLOUM score TEX <T
''');
    }
  }



 

}
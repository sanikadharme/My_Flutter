import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  // singleton - no object
  DbHelper._();

  static final DbHelper getInstance = DbHelper._();

  // table note
  static final String TABLE_NOTE = "notes";
  static final String COLUMN_NOTE_SNO = "s_no";
  static final String COLUMN_NOTE_TITLE = "title";
  static final String COLUMN_NOTE_DESC = "description";

  Database? myDB;

  // db Open (path -> if exists then open else create db)
  Future getDB() async {
    // myDB ??= await openDB();
    myDB = myDB ?? await openDB();
    return myDB;

    // if(myDB!=null){
    //   return myDB!;
    // }  else{
    //   myDB = await openDB();
    //   return myDB!;
    // }
  }

  Future<Database> openDB() async {
    Directory appdir = await getApplicationDocumentsDirectory();

    String dbpath = join(appdir.path, "noteDB.db");

    return await openDatabase(
      dbpath,
      onCreate: (db, version) {
        //  create all your tables here
        db.execute(
          "create table  $TABLE_NOTE ($COLUMN_NOTE_SNO integer primary key autoincrement, $COLUMN_NOTE_TITLE text , $COLUMN_NOTE_DESC text)",
        );
      },
      version: 1,
    );
  }

  // all queries

  // insertion
  Future<bool> addNote({required String mTitle, required String mDesc}) async {
    var db = await getDB();

    int rowsEffected = await db.insert(TABLE_NOTE, {
      COLUMN_NOTE_TITLE: mTitle,
      COLUMN_NOTE_DESC: mDesc,
    });

    return rowsEffected > 0;
  }

  // Reading all data
  Future<List<Map<String, dynamic>>> getAllNotes() async {
    var db = await getDB();

    List<Map<String, dynamic>> mData = await db.query(TABLE_NOTE);

    return mData;
  }

  //  Update data
  Future<bool> updatenote({
    required String mTitle,
    required String mDesc,
    required int sno,
  }) async {
    var db = await getDB();

    int rowsaffected = await db.update(TABLE_NOTE, {
      COLUMN_NOTE_TITLE: mTitle,
      COLUMN_NOTE_DESC: mDesc,
    }, where: "$COLUMN_NOTE_SNO = $sno");

    return rowsaffected > 0;
  }

  // Delete note
  Future<bool> deletenote({required int sno}) async {
    var db = await getDB();

    int rowsaffected = await db.delete(
      TABLE_NOTE,
      where: "$COLUMN_NOTE_SNO = ?",
      whereArgs: ["$sno"],
    );

    return rowsaffected > 0;
  }
}

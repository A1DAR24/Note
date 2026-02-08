import "package:drift/drift.dart";
import 'package:drift/native.dart';
import 'package:note/database/notes.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:path/path.dart' as p;

part 'app_database.g.dart';

@DriftDatabase(tables: [Notes])

class AppDatabase extends _$AppDatabase{
  AppDatabase(): super(_openConnection());

  @override 
  int get schemaVersion => 1;
  
  //Функция добавления
  Future<int> insertNote(NotesCompanion note){
    return into(notes).insert(note);
  }
  //Функция получения
  Future<List<Note>> getNoteList() {
    return select(notes).get();
  }
    //Функция обновления
  Future<int> updateNote(int id, NotesCompanion data) {
    return (update(notes)..where((t) => t.id.equals(id))).write(data);
  }
    //Функция удаления
  Future<int> deleteNote(int id){
    return (delete(notes)..where((t) => t.id.equals(id))).go();
  }

}

LazyDatabase _openConnection(){
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'app.db'));
    return NativeDatabase(file);
  }
  );

}
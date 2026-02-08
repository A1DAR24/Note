import 'package:note/database/app_database.dart';
import 'package:drift/drift.dart';

abstract class NoteRepository {
  
  Future<List<Note>> fetchList();
 Future<int> addNote({required String title, required String description, required String createdAt,});

 Future<bool> updateNote(int id, String title, String description);
  Future<int> deleteNote(int id);
}

class NoteRepositoryImpl implements NoteRepository {
  //обертка над дазой данных
  final AppDatabase db;

  NoteRepositoryImpl(this.db);

  @override
Future<int> addNote({required String title, required String description, required String createdAt}) => db.insertNote(
    NotesCompanion(
      title: Value(title),
      description: Value(description),
      createdAt: Value(createdAt),
    ));


  @override
  Future<List<Note>> fetchList() => db.getNoteList();
  
  @override
  Future<int> deleteNote(int id) => db.deleteNote(id);
  
  @override
  Future<bool> updateNote(int id, String title, String description) async {
    final affectedRows = await db.updateNote(id, NotesCompanion(
      title: Value(title),
      description: Value(description),
    ));
    return affectedRows > 0;
  }
}
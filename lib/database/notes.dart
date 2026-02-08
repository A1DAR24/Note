import "package:drift/drift.dart";

class Notes extends Table{
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 3, max: 30)();
  TextColumn get description => text().withLength(min: 3, max: 300)();
  TextColumn get createdAt => text()();
  
}
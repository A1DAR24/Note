import 'package:note/deteil/deteil_state.dart';
import 'package:note/repository.dart';
import 'package:bloc/bloc.dart';
import 'package:note/database/app_database.dart';

class DeteilViewModel {
  final NoteRepository repo;
  DeteilViewModel({required this.repo});

  

  Future<void> updateNote(id, title, description) => repo.updateNote(id, title, description);
}

class DeteilCubit extends Cubit<DeteilState>{
  final DeteilViewModel vm;
  final Note initialNote;

  DeteilCubit({required this.vm, required this.initialNote, }) : super(DeteilState.initial(initialNote));

  

  Future<void> update(id, title, description) => vm.updateNote(id, title, description);
}
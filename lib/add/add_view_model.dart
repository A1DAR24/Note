import 'add_state.dart';
import 'package:note/repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddPageViewModel {
  final NoteRepository repo;

  AddPageViewModel({required this.repo});

  Future<int> addNote({required String title, required String description, required String createdAt}) { 
    return repo.addNote(title: title, description: description, createdAt: createdAt);
  }
  
}

class AddPageCubit extends Cubit<AddPageState>{
  final AddPageViewModel vm;

  AddPageCubit({required this.vm}) : super(AddPageState.initial());

  Future<void> saveTask(String title, String description, String createdAt) async {
    try{
      await vm.addNote(title: title, description: description, createdAt: createdAt);
      emit(state.copyWith(save: true));
    } catch(e){
      emit(state.copyWith(save: false));
    }
  }
}
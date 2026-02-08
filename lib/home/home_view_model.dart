import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note/database/app_database.dart';
import 'home_state.dart';
import 'package:note/repository.dart';

class HomeViewModel {
  final NoteRepository repo;

  HomeViewModel({required this.repo});

  Future<List<Note>> loadList() => repo.fetchList();

  
  Future<int> addTest({required String title, required String description, required String createdAt}){
    return repo.addNote(title: title, description: description, createdAt: createdAt);
  }

  Future<void> deleteNote(int id) => repo.deleteNote(id);
}

class HomeCubit extends Cubit<HomeState>{
  final HomeViewModel vm;

  HomeCubit({required this.vm}) : super(HomeState.initial());

  Future<void> init() async{
    emit(state.copyWith(isLoading: true, error: null));

    try{
      final items = await vm.loadList();
      final filteredItems = _filterByDate(items);
      emit(state.copyWith(isLoading: false, items: filteredItems));
    }catch(e){
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }


  List<Note> _filterByDate(List<Note> items){
    return [...items]..sort((a, b) => b.createdAt.compareTo(a.createdAt),);
  }

  Future<void> addNote({required String title, String? description}) async {
  try {
    if (title.isEmpty) throw Exception("Заголовок пуст");

    await vm.repo.addNote(
      title: title, 
      description: description ?? '', 
      createdAt: DateTime.now().toString()
    );

    await init(); 
  } catch (e) {
    emit(state.copyWith(isLoading: false, error: e.toString()));
  }
}

  Future<void> deleteNote(int id) async {
    try {
      await vm.deleteNote(id); // Удаляем через ViewModel
      await init(); // Перезагружаем список, чтобы заметка исчезла
    } catch (e) {
      emit(state.copyWith(error: "Не удалось удалить: $e"));
    }
  }
  
}
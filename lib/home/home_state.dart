import 'package:note/database/app_database.dart';

class HomeState {

  final List<Note> items;
  final bool isLoading;
  final String? error;

  const HomeState({required this.items, required this.isLoading, required this.error,});

  factory HomeState.initial() => const HomeState(items: [], isLoading: false, error: null);

  HomeState copyWith({
    List<Note>? items,
    bool? isLoading,
    String? error,
  }){
    return HomeState(items: items ?? this.items, isLoading: isLoading ?? this.isLoading, error: error ?? this.error);
  }

}
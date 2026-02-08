import 'package:note/database/app_database.dart';

class DeteilState {
  final Note note;           
  final bool isLoading;      
  final String? error;       
  final bool isFinished;     

  DeteilState({
    required this.note,
    this.isLoading = false,
    this.error,
    this.isFinished = false,
  });

  factory DeteilState.initial(Note note) => DeteilState(note: note);

  DeteilState copyWith({
    Note? note,
    bool? isLoading,
    String? error,
    bool? isFinished,
  }) {
    return DeteilState(
      note: note ?? this.note,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      isFinished: isFinished ?? this.isFinished,
    );
  }

}
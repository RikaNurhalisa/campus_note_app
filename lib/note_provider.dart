import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'note_service.dart';
import 'note_model.dart';

final noteServiceProvider = Provider<NoteService>((ref) {
  return NoteService();
});

final notesProvider = FutureProvider<List<Note>>((ref) async {
  return ref.read(noteServiceProvider).fetchNotes();
});

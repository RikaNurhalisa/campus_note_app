import 'package:supabase_flutter/supabase_flutter.dart';
import 'note_model.dart';

class NoteService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // ================= FETCH =================
  Future<List<Note>> fetchNotes() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return [];

    final data = await _supabase
        .from('notes')
        .select()
        .eq('user_id', user.id)
        .order('id', ascending: false);

    return (data as List).map((e) => Note.fromMap(e)).toList();
  }

  // ================= ADD =================
  Future<void> addNote(
    String title,
    String content,
    String subject,
  ) async {
    final user = _supabase.auth.currentUser;
    if (user == null) return;

    await _supabase.from('notes').insert({
      'title': title,
      'content': content,
      'subject': subject,
      'user_id': user.id,
    });
  }

  // ================= UPDATE (INI YANG KURANG) =================
  Future<void> updateNote(
    int id,
    String title,
    String content,
    String subject,
  ) async {
    await _supabase.from('notes').update({
      'title': title,
      'content': content,
      'subject': subject,
    }).eq('id', id);
  }

  // ================= DELETE =================
  Future<void> deleteNote(int id) async {
    await _supabase.from('notes').delete().eq('id', id);
  }
}

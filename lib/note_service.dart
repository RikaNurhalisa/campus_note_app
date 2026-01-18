import 'package:supabase_flutter/supabase_flutter.dart';
import 'note_model.dart';

class NoteService {
final SupabaseClient _client = Supabase.instance.client;

// ================= FETCH =================
Future<List<Note>> fetchNotes() async {
 final List data = await _client
     .from('notes')
     .select()
     .order('id', ascending: false);

 return data.map((e) => Note.fromMap(e)).toList();
}

// ================= ADD =================
Future<void> addNote(
 String title,
 String content,
 String subject,
) async {
 await _client.from('notes').insert({
   'title': title,
   'content': content,
   'subject': subject,
 });
}

// ================= UPDATE =================
Future<void> updateNote(
 int id,
 String title,
 String content,
 String subject,
) async {
 await _client
     .from('notes')
     .update({
       'title': title,
       'content': content,
       'subject': subject,
     })
     .eq('id', id);
}

// ================= DELETE =================
Future<void> deleteNote(int id) async {
 await _client.from('notes').delete().eq('id', id);
}
}

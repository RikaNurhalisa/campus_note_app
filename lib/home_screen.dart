import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'note_model.dart';
import 'note_provider.dart';
import 'search_provider.dart';
import 'add_note_screen.dart';
import 'edit_note_screen.dart';

// HomeScreen dengan CRUD & Search
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notesAsync = ref.watch(notesProvider); // ambil semua note
    final searchQuery = ref.watch(searchProvider); // search query

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        title: const Text('Campus Note App'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddNoteScreen()),
          );
          ref.invalidate(notesProvider); // refresh list setelah tambah
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _searchBar(ref),
            const SizedBox(height: 16),
            _welcomeBanner(),
            const SizedBox(height: 20),
            Expanded(
              child: notesAsync.when(
                data: (notes) {
                  // filter note sesuai search
                  final filteredNotes = notes
                      .where((n) =>
                          n.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
                          n.content.toLowerCase().contains(searchQuery.toLowerCase()))
                      .toList();

                  if (filteredNotes.isEmpty) {
                    return const Center(
                      child: Text(
                        'Tidak ada catatan',
                        style: TextStyle(color: Colors.grey),
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: filteredNotes.length,
                    itemBuilder: (context, index) {
                      return _noteCard(context, ref, filteredNotes[index]);
                    },
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text(e.toString())),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget search bar
  Widget _searchBar(WidgetRef ref) {
    return TextField(
      onChanged: (value) => ref.read(searchProvider.notifier).state = value,
      decoration: InputDecoration(
        hintText: 'Cari catatan...',
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  // Widget banner selamat datang
  Widget _welcomeBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [Colors.indigo, Colors.blueAccent],
        ),
      ),
      child: const Row(
        children: [
          Expanded(
            child: Text(
              'Welcome 👋\nKelola catatan kuliahmu dengan mudah',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                height: 1.4,
              ),
            ),
          ),
          Icon(Icons.school, color: Colors.white, size: 40),
        ],
      ),
    );
  }

  // Widget note card (MODIFIKASI: Menggunakan data asli dari Model)
  Widget _noteCard(BuildContext context, WidgetRef ref, Note note) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color.fromARGB(13, 0, 0, 0),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.indigo.withAlpha(25),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.description, color: Colors.indigo),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // MENAMPILKAN MATA KULIAH SESUAI DATA YANG DIINPUT
                // Ganti .subject menjadi .category jika di model Anda namanya category
                Text(
                  "Mata Kuliah: ${note.subject}", 
                  style: const TextStyle(
                    fontSize: 12, 
                    fontWeight: FontWeight.bold, 
                    color: Colors.indigo
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  note.title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(
                  note.content,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          Column(
            children: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => EditNoteScreen(note: note)),
                  );
                  ref.invalidate(notesProvider);
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => _confirmDelete(context, ref, note.id),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Dialog konfirmasi delete
  void _confirmDelete(BuildContext context, WidgetRef ref, int noteId) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Hapus Catatan'),
        content: const Text('Yakin ingin menghapus catatan ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            onPressed: () async {
              await ref.read(noteServiceProvider).deleteNote(noteId);
              ref.invalidate(notesProvider); // refresh list
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}
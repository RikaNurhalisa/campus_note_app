import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'note_model.dart';
import 'note_provider.dart';
import 'subject_list.dart';

class EditNoteScreen extends ConsumerStatefulWidget {
  final Note note;

  const EditNoteScreen({super.key, required this.note});

  @override
  ConsumerState<EditNoteScreen> createState() => _EditNoteScreenState();
}

class _EditNoteScreenState extends ConsumerState<EditNoteScreen> {
  late TextEditingController titleController;
  late TextEditingController contentController;

  String? selectedSubject;

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(text: widget.note.title);
    contentController = TextEditingController(text: widget.note.content);

    // 🔥 ANTI RED SCREEN
    if (subjectList.contains(widget.note.subject)) {
      selectedSubject = widget.note.subject;
    } else {
      selectedSubject = subjectList.first;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        title: const Text('Edit Catatan'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _inputField(
              controller: titleController,
              label: 'Judul Catatan',
              icon: Icons.title,
            ),
            const SizedBox(height: 16),

            _subjectDropdown(),
            const SizedBox(height: 16),

            _inputField(
              controller: contentController,
              label: 'Isi Catatan',
              icon: Icons.notes,
              maxLines: 5,
            ),
            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: const Text(
                  'Simpan Perubahan',
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: _saveNote,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= INPUT FIELD =================
  Widget _inputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }

  // ================= DROPDOWN =================
  Widget _subjectDropdown() {
    return DropdownButtonFormField<String>(
      value: selectedSubject,
      items: subjectList
          .map(
            (e) => DropdownMenuItem(
              value: e,
              child: Text(e),
            ),
          )
          .toList(),
      onChanged: (value) {
        setState(() {
          selectedSubject = value!;
        });
      },
      decoration: InputDecoration(
        labelText: 'Mata Kuliah',
        prefixIcon: const Icon(Icons.book),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }

  // ================= SAVE =================
  Future<void> _saveNote() async {
    if (titleController.text.isEmpty ||
        contentController.text.isEmpty ||
        selectedSubject == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Semua field wajib diisi')),
      );
      return;
    }

    await ref.read(noteServiceProvider).updateNote(
          widget.note.id,
          titleController.text,
          contentController.text,
          selectedSubject!,
        );

    ref.invalidate(notesProvider);
    Navigator.pop(context);
  }
}

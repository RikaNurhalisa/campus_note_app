class Note {
  final int id;
  final String title;
  final String content; // ISI CATATAN
  final String subject; // MATA KULIAH

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.subject,
  });

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as int,
      title: map['title'] as String,
      content: map['content'] as String, // ✅ BENAR
      subject: map['subject'] as String, // ✅ BENAR
    );
  }

  get course => null;

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'content': content, // ✅ BENAR
      'subject': subject, // ✅ BENAR
    };
  }
}

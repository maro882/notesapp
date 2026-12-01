class NoteModel {
  final int id;
  final String title;
  final String description;
  final String date;

  NoteModel({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
  });
}

class NotesModel {
  final List<NoteModel> notes;

  NotesModel({required this.notes});

  factory NotesModel.fromJson(Map<String, dynamic> json) {
    final tempList = json['notes']
        .map<NoteModel>(
          (note) => NoteModel(
        id: note['id'],
        title: note['title'],
        description: note['description'],
        date: note['date'],
      ),
    )
        .toList();

    return NotesModel(notes: tempList);
  }
}
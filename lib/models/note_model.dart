class NoteModel {
  final int id;
  final String title;
  final String description;
  final String date;

  new({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
  });
}

class Note {
  final String message;
  final List<NoteModel> notes;

  new({required this.message, required this.notes});

  factory Note.fromJson(Map<String, dynamic> json) {
    final tempList = json["notes"]
        .map<NoteModel>(
          (note) => NoteModel(
            id: note["id"] ?? 0,
            title: note["title"] ?? "",
            description: note["description"] ?? "",
            date: note["date"] ?? "",
          ),
        )
        .toList();

    return Note(message: json["message"] ?? "", notes: tempList);
  }
}

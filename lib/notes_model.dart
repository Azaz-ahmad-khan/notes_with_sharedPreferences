class NotesModel {
  final String notesText;
  final String subtitleField;

  NotesModel({required this.notesText, required this.subtitleField});

  factory NotesModel.fromJson(Map<String, dynamic> notes) {
    return NotesModel(
      notesText: notes['notesText'],
      subtitleField: notes['subtitleField'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
    'notesText':notesText,
    'subtitleField':subtitleField
    };
  }
}

class NoteModel {
  final String title;
  final String subtitle;

  const NoteModel({required this.title, required this.subtitle});

  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'subtitle': subtitle,
      };

  NoteModel copyWith({String? title, String? subtitle}) {
    return NoteModel(
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
    );
  }
}
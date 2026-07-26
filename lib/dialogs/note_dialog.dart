import 'package:flutter/material.dart';
import 'package:notes_app/providers/notes_provider.dart';

Future<void> showNoteDialog({
  required BuildContext context,
  required NotesProvider provider,
  bool isEditing = false,
  int? index,
  String initialTitle = '',
  String initialSubtitle = '',
}) {
  // Local controllers scoped to the dialog lifetime
  final titleC = TextEditingController(text: initialTitle);
  final subtitleC = TextEditingController(text: initialSubtitle);

  return showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(isEditing ? 'Update Note' : 'Add Note'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(
            controller: isEditing ? titleC : provider.titleController,
            decoration: InputDecoration(
              labelText: 'Title',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: isEditing ? subtitleC : provider.subtitleController,
            decoration: InputDecoration(
              labelText: 'Subtitle',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Cancel'),
        ),
        OutlinedButton(
          onPressed: () async {
            final title =
                isEditing ? titleC.text : provider.titleController.text;
            final subtitle =
                isEditing ? subtitleC.text : provider.subtitleController.text;

            if (title.isEmpty || subtitle.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Title and subtitle are required')),
              );
              return;
            }

            if (isEditing && index != null) {
              await provider.updateNote(index, title, subtitle);
            } else {
              await provider.addNote(title, subtitle);
              provider.titleController.clear();
              provider.subtitleController.clear();
            }
            if (ctx.mounted) Navigator.pop(ctx);
          },
          child: Text(isEditing ? 'Update' : 'Add'),
        ),
      ],
    ),
  );
}
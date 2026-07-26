import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:notes_app/models/note_model.dart';

class NoteListTile extends StatelessWidget {
  const NoteListTile({
    super.key,
    required this.note,
    required this.index,
    required this.onDelete,
    required this.onUpdate,
  });

  final NoteModel note;
  final int index;
  final VoidCallback onDelete;
  final VoidCallback onUpdate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Slidable(
        startActionPane: ActionPane(
          motion: const ScrollMotion(),
          children: [
            SlidableAction(
              onPressed: (_) => onDelete(),
              icon: Icons.delete,
              backgroundColor: Colors.orange,
              label: 'Delete',
            ),
            SlidableAction(
              onPressed: (_) => onUpdate(),
              icon: Icons.edit,
              backgroundColor: Colors.green,
              label: 'Update',
            ),
          ],
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.all(5),
          tileColor: Colors.grey.shade300,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          leading: CircleAvatar(child: Text('${index + 1}')),
          title: Text(note.title),
          subtitle: Text(note.subtitle),
        ),
      ),
    );
  }
}
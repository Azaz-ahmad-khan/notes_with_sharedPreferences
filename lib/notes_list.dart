import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:notes_app/notes_provider.dart';
import 'package:provider/provider.dart';

class NotesList extends StatelessWidget {
  const NotesList({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NotesProvider>(
      builder: (context, vM, child) {
        return Scaffold(
          floatingActionButton: FloatingActionButton(
            onPressed: () async {
              await shownotesDialogue(context: context, vM: vM);
            },
            child: Icon(Icons.add),
          ),
          appBar: AppBar(
            title: Text('Notes With SharedPreferences'),
            centerTitle: true,
            backgroundColor: Colors.cyanAccent,
          ),
          body: vM.notesList.isEmpty
              ? Center(child: Text('No Notes Available'))
              : ListView.builder(
                  itemCount: vM.notesList.length,
                  itemBuilder: (context, index) {
                    final notes = vM.notesList[index];
                    return Padding(
                      padding: EdgeInsetsGeometry.all(8.0),
                      child: Slidable(
                        startActionPane: ActionPane(
                          motion: ScrollMotion(),
                          children: [
                            SlidableAction(
                              onPressed: (context) => vM.deleteNote(index),
                              icon: Icons.delete,
                              backgroundColor: Colors.orange,
                              label: 'Delete',
                            ),
                            SlidableAction(
                              onPressed: (contex) async {
                                final currentNote = vM.notesList[index];
                                final editDescriptionController =
                                    TextEditingController(
                                      text: currentNote.notesText,
                                    );
                                TextEditingController editSubtitleController =
                                    TextEditingController(
                                      text: currentNote.subtitleField,
                                    );
                                await shownotesDialogue(
                                  context: context,
                                  vM: vM,
                                  descriptionC: editDescriptionController,
                                  isEditing: true,
                                  subtitleC: editSubtitleController,
                                  index: index,
                                );
                              },
                              icon: Icons.update,
                              backgroundColor: Colors.green,
                              label: 'Update',
                            ),
                          ],
                        ),
                        child: ListTile(
                          contentPadding: EdgeInsets.all(5),
                          tileColor: Colors.grey.shade300,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(10),
                          ),

                          leading: CircleAvatar(
                            child: Text((index + 1).toString()),
                          ),
                          title: Text(notes.notesText),
                          subtitle: Text('Subtitle: ${notes.subtitleField}'),
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }

  Future<void> shownotesDialogue({
    required BuildContext context,
    required NotesProvider vM,
    TextEditingController? descriptionC,
    TextEditingController? subtitleC,
    bool isEditing = false,
    int? index,
  }) async {
    return showDialog(
      context: context,
      builder: (context) {
        return !isEditing
            ? AlertDialog(
                content: Column(
                  mainAxisSize: .min,
                  children: [
                    TextFormField(
                      controller: vM.descriptionController,

                      decoration: InputDecoration(
                        label: Text('description'),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: vM.subtitleController,

                      decoration: InputDecoration(
                        label: Text('subtitle'),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ],
                ),
                actions: [
                  Row(
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text('Cancel'),
                      ),
                      SizedBox(width: 4),
                      OutlinedButton(
                        onPressed: () async {
                          if (vM.descriptionController.text.isEmpty ||
                              vM.subtitleController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Description or Subtitle is Empty',
                                ),
                              ),
                            );
                            return;
                          }
                          vM.addNote(
                            vM.descriptionController.text,
                            vM.subtitleController.text,
                          );
                          vM.descriptionController.clear();
                          vM.subtitleController.clear();
                          Navigator.of(context).pop();
                        },
                        child: Text('Add Notes'),
                      ),
                    ],
                  ),
                ],
              )
            : AlertDialog(
                content: Column(
                  mainAxisSize: .min,
                  children: [
                    TextFormField(
                      controller: descriptionC,

                      decoration: InputDecoration(
                        label: Text('description'),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: subtitleC,

                      decoration: InputDecoration(
                        label: Text('subtitle'),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ],
                ),
                actions: [
                  Row(
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text('Cancel'),
                      ),
                      SizedBox(width: 4),
                      OutlinedButton(
                        onPressed: () async {
                          if (descriptionC != null &&
                              subtitleC != null &&
                              index != null) {
                            vM.updateNotes(
                              index,
                              descriptionC.text,
                              subtitleC.text,
                            );
                            subtitleC.clear();
                            descriptionC.clear();
                            Navigator.of(context).pop();
                          }
                        },
                        child: Text('Update Notes'),
                      ),
                    ],
                  ),
                ],
              );
      },
    );
  }
}

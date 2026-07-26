import 'package:flutter/material.dart';
import 'package:notes_app/dialogs/note_dialog.dart';
import 'package:notes_app/providers/notes_provider.dart';
import 'package:notes_app/widgets/note_list_tile.dart';
import 'package:notes_app/widgets/note_search_bar.dart';
import 'package:provider/provider.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NotesProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('My Notes'),
            centerTitle: true,
            backgroundColor: Colors.cyanAccent,
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => showNoteDialog(context: context, provider: provider),
            child: const Icon(Icons.add),
          ),
          body: provider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : provider.notesList.isEmpty
                  ? const Center(child: Text('No notes yet — tap + to add one'))
                  : Column(
                      children: [
                        NoteSearchBar(
                          onChanged: provider.search,
                          onClear: provider.clearSearch,
                        ),
                        Expanded(child: _buildList(context, provider)),
                      ],
                    ),
        );
      },
    );
  }

  Widget _buildList(BuildContext context, NotesProvider provider) {
    final list =
        provider.isSearching ? provider.filteredList : provider.notesList;

    if (provider.isSearching && list.isEmpty) {
      return const Center(child: Text('No notes matched your search'));
    }

    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (context, index) {
        final note = list[index];
        // Real index in notesList needed for mutations
        final realIndex = provider.notesList.indexOf(note);
        return NoteListTile(
          note: note,
          index: index,
          onDelete: () => provider.deleteNote(realIndex),
          onUpdate: () => showNoteDialog(
            context: context,
            provider: provider,
            isEditing: true,
            index: realIndex,
            initialTitle: note.title,
            initialSubtitle: note.subtitle,
          ),
        );
      },
    );
  }
}
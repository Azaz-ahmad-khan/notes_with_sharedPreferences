import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:notes_app/notes_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotesProvider extends ChangeNotifier {
  bool isloading = false;
  NotesProvider() {
    loadNotes();
  }
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController subtitleController = TextEditingController();
  List<NotesModel> notesList = [];
  Future<List<NotesModel>> loadNotes() async {
    isloading = true;
    notifyListeners();
    final SharedPreferences pref = await SharedPreferences.getInstance();
    String? jsonString = pref.getString('saved_notes');
    if (jsonString == null) return [];
    List strings = jsonDecode(jsonString);
    notesList = strings.map((n) => NotesModel.fromJson(n)).toList();
    isloading = false;
    notifyListeners();
    return notesList;
  }

  Future<void> saveNotes() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    String jsonString = jsonEncode(notesList.map((n) => n.toJson()).toList());
    pref.setString('saved_notes', jsonString);
    notifyListeners();
  }

  void addNote(String notesDescription, String subTitle) {
    final NotesModel note = NotesModel(
      notesText: notesDescription,
      subtitleField: subTitle,
    );
    notesList.add(note);
    saveNotes();
    notifyListeners();
  }

  void deleteNote(int index) async {
    notesList.removeAt(index);
    await saveNotes();
    notifyListeners();
  }

  void updateNotes(int index, String newDescription, String subtitle) async {
    notesList[index] = NotesModel(
      notesText: newDescription,
      subtitleField: subtitle,
    );
    await saveNotes();
    notifyListeners();
  }
}

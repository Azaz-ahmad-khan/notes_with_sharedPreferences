import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:notes_app/models/note_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotesProvider extends ChangeNotifier {
  static const String _storageKey = 'saved_notes';

  final TextEditingController titleController = TextEditingController();
  final TextEditingController subtitleController = TextEditingController();

  List<NoteModel> _notesList = [];
  List<NoteModel> _filteredList = [];
  bool _isLoading = false;
  bool _isSearching = false;

  // Getters — UI reads these, never the private fields
  List<NoteModel> get notesList => _notesList;
  List<NoteModel> get filteredList => _filteredList;
  bool get isLoading => _isLoading;
  bool get isSearching => _isSearching;

  NotesProvider() {
    _loadNotes();
  }

  @override
  void dispose() {
    titleController.dispose();
    subtitleController.dispose();
    super.dispose();
  }

  // ── Private helpers ────────────────────────────────────────────

  Future<void> _loadNotes() async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_storageKey);
      if (jsonString != null) {
        final List decoded = jsonDecode(jsonString);
        _notesList = decoded.map((e) => NoteModel.fromJson(e)).toList();
      }
    } catch (_) {
      _notesList = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _saveNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(_notesList.map((n) => n.toJson()).toList());
    await prefs.setString(_storageKey, jsonString);
  }

  // ── Public API ─────────────────────────────────────────────────

  Future<void> addNote(String title, String subtitle) async {
    _notesList.add(NoteModel(title: title, subtitle: subtitle));
    await _saveNotes();
    notifyListeners();
  }

  Future<void> deleteNote(int index) async {
    _notesList.removeAt(index);
    await _saveNotes();
    notifyListeners();
  }

  Future<void> updateNote(int index, String title, String subtitle) async {
    _notesList[index] = _notesList[index].copyWith(title: title, subtitle: subtitle);
    await _saveNotes();
    notifyListeners();
  }

  // Search state is fully owned by the provider — UI never sets it directly
  void search(String query) {
    _isSearching = query.isNotEmpty;
    _filteredList = query.isEmpty
        ? []
        : _notesList
            .where((note) =>
                note.title.toLowerCase().contains(query.toLowerCase()) ||
                note.subtitle.toLowerCase().contains(query.toLowerCase()))
            .toList();
    notifyListeners();
  }

  void clearSearch() {
    _isSearching = false;
    _filteredList = [];
    notifyListeners();
  }
}
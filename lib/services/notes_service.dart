import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/note.dart';
import 'auth_service.dart';

class NotesService {
  NotesService._();
  static final NotesService instance = NotesService._();

  Future<SharedPreferences> _prefs() => SharedPreferences.getInstance();

  Future<String?> _currentEmail() => AuthService.instance.currentEmail();

  Future<String> _key() async {
    final email = await _currentEmail();
    return 'notes_${email ?? "guest"}';
  }

  Future<List<Note>> fetchNotes() async {
    final p = await _prefs();
    final k = await _key();
    final raw = p.getString(k);
    if (raw == null) return [];
    final List data = json.decode(raw) as List;
    final notes = data
        .map((e) => Note.fromJson(e as Map<String, dynamic>))
        .toList();
    // Newest first
    notes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return notes;
  }

  Future<void> _saveNotes(List<Note> notes) async {
    final p = await _prefs();
    final k = await _key();
    final encoded = json.encode(notes.map((n) => n.toJson()).toList());
    await p.setString(k, encoded);
  }

  Future<Note> addNote({required String title, required String content}) async {
    final notes = await fetchNotes();
    final n = Note.newNote(title: title, content: content);
    notes.insert(0, n);
    await _saveNotes(notes);
    return n;
  }

  Future<bool> updateNote(Note updated) async {
    final notes = await fetchNotes();
    final idx = notes.indexWhere((n) => n.id == updated.id);
    if (idx == -1) return false;
    updated.updatedAt = DateTime.now();
    notes[idx] = updated;
    await _saveNotes(notes);
    return true;
  }

  Future<bool> deleteNote(String id) async {
    final notes = await fetchNotes();
    final before = notes.length;
    notes.removeWhere((n) => n.id == id);
    final changed = notes.length != before;
    if (changed) await _saveNotes(notes);
    return changed;
  }

  Future<void> deleteAll() async {
    final p = await _prefs();
    final k = await _key();
    await p.remove(k);
  }
}

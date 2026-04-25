import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/note.dart';

enum NoteState { idle, loading, success, error }

class NoteProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  NoteState _state = NoteState.idle;
  List<Note> _notes = [];
  String _errorMessage = '';

  NoteState get state => _state;
  List<Note> get notes => _notes;
  String get errorMessage => _errorMessage;

  Future<void> fetchNotes() async {
    _state = NoteState.loading;
    _errorMessage = '';
    notifyListeners();
    try {
      _notes = await _apiService.getNotes();
      _state = NoteState.success;
    } catch (e) {
      _state = NoteState.error;
      _errorMessage = 'Gagal memuat data. Periksa koneksi server.';
    }
    notifyListeners();
  }

  Future<bool> createNote(String title) async {
    try {
      await _apiService.createNote(title);
      await fetchNotes();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal menambah note';
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateNote(int id, String title) async {
    try {
      await _apiService.updateNote(id, title);
      await fetchNotes();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal mengupdate note';
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteNote(int id) async {
    try {
      await _apiService.deleteNote(id);
      await fetchNotes();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal menghapus note';
      notifyListeners();
      return false;
    }
  }
}
import 'package:flutter/foundation.dart';
import 'package:trial_a/models/note_model.dart';
import 'package:trial_a/services/note_service.dart';

class NoteProvider extends ChangeNotifier {
  Note? note;
  bool _isLoading = false;
  String? errorMessage;

  Future<void> getNotes() async {
    if (_isLoading) return;

    _isLoading = true;
    errorMessage = null;
    try {
      note = await NoteService.getNotes();
    } catch (error) {
      errorMessage = error.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addNote({
    required String title,
    required String description,
  }) async {
    await NoteService.addNote(title: title, description: description);
    await getNotes();
    notifyListeners();
  }

  Future<void> deleteNote({required int id}) async {
    await NoteService.deleteNote(id: id);
    await getNotes();
    notifyListeners();
  }
}

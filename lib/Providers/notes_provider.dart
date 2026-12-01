import 'package:flutter/material.dart';
import '../Services/note_services.dart';
import '../models/note_model.dart';

class NotesAppProvider extends ChangeNotifier {
  NotesModel? datamodel;

  Future<void> getAllData() async {
    datamodel = await NotesService.getData();
    notifyListeners();
  }

  Future<void> addNote({
    required String title,
    required String description,
  }) async {
    await NotesService.addItem(title: title, description: description);

    await getAllData();
  }

  Future<void> deleteNote(int id) async {
    await NotesService.deleteItem(id: id);

    await getAllData();
  }
}
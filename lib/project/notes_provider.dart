import 'package:material_ui/material_ui.dart';
import 'package:notesapp/Models/note_model.dart';

import '../Services/note_services.dart';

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

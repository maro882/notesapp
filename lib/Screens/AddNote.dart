import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Providers/notes_provider.dart';

class AddNote extends StatelessWidget {
  const AddNote({super.key});

  @override
  Widget build(BuildContext context) {
    String newNoteTitle = '';
    String newNoteDescription = '';
    final noteObject = context.read<NotesAppProvider>();

    return Container(
      padding: const EdgeInsets.all(30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const SizedBox(width: 48),
              Expanded(
                child: Text(
                  "Add New Note",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    color: const Color(0xff6D4AAE),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const SizedBox(height: 10),
          TextFormField(
            onChanged: (newText) {
              newNoteTitle = newText;
            },
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              prefixIcon: const Icon(Icons.title),
              hintText: "Title",
            ),
          ),
          const SizedBox(height: 10),
          TextFormField(
            maxLines: 3,
            onChanged: (newText) {
              newNoteDescription = newText;
            },
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              prefixIcon: const Icon(Icons.description_outlined),
              hintText: "Description",
            ),
          ),
          const SizedBox(height: 20),
          TextButton(
            onPressed: () {
              if (newNoteTitle.trim() != '' &&
                  newNoteDescription.trim() != '') {
                noteObject.addNote(
                  title: newNoteTitle.trim(),
                  description: newNoteDescription.trim(),
                );
              }
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(
              backgroundColor: const Color(0xff6D4AAE),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: const Text(
              "Add",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

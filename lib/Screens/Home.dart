import 'package:flutter/material.dart';
import 'package:notesapp/Providers/profile_provider.dart';
import 'package:notesapp/Screens/profile_screen.dart';
import 'package:provider/provider.dart';

import '../Custom_Widgets/NoteTile.dart';
import '../Providers/notes_provider.dart';
import 'AddNote.dart';


class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ProfileAppProvider provider = Provider.of(context);
    return Scaffold(
      backgroundColor: const Color(0xff6D4AAE), // Background color for the main screen
      body: Container(
        padding: const EdgeInsets.only(
          top: 60,
          left: 20,
          right: 20,
          bottom: 20,
        ), // Padding around the body content
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header Row with Icon, App Title and Profile icon
            Row(
              children: [
                const Icon(Icons.edit_note, size: 40, color: Colors.white),
                const Text(
                  "Notes",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: ()async {
                    await provider.fetchProfile();
                    Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen(),));
                  },
                  icon: const Icon(
                    Icons.person_outline,
                    size: 30,
                    color: Colors.white,
                  ),
                ),
              ],
            ),

            // Displaying total number of notes
            Consumer<NotesAppProvider>(
              builder: (context, noteObject, child) {
                final total = noteObject.datamodel?.notes.length ?? 0;
                return Text(
                  "$total Notes", // Show total notes count
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                );
              },
            ),
            const SizedBox(height: 20), // Spacing between elements
            // Main notes list container
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),

                // Consumer to get the notes list from NotesProvider
                child: Consumer<NotesAppProvider>(
                  builder: (context, noteObject, child) {
                    final notes = noteObject.datamodel?.notes; // List of notes

                    // If notes are null, fetch data and show a loading spinner
                    if (notes == null) {
                      noteObject.getAllData();
                      return const Center(child: CircularProgressIndicator());
                    } else {
                      // Build a list of notes if data is available
                      return Expanded(
                        child: ListView.separated(
                          padding: const EdgeInsets.only(bottom: 70),
                          itemCount: notes.length,
                          separatorBuilder: (context, index) =>
                          const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            return NoteTile(
                              noteTitle: notes[index].title,
                              noteDescription: notes[index].description,
                              noteDate: notes[index].date,

                              onDelete: () {
                                noteObject.deleteNote(notes[index].id);
                              },
                            );
                          },
                        ),
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),

      // Floating Action Button to open the add note screen
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Show the modal bottom sheet for adding a new note
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.white,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            builder: (context) {
              // lifts the sheet above the keyboard
              return Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: const AddNote(),
              );
            },
          );
        },
        backgroundColor: const Color(0xff6D4AAE),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.0),
        ),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:notes_app/components/drawer.dart';
import 'package:notes_app/components/note_tile.dart';
import 'package:notes_app/models/note.dart';
import 'package:notes_app/models/note_database.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    readNote();
  }

  //text editing controller
  TextEditingController textEditingController = TextEditingController();

  //create
  void createNote() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        content: TextField(controller: textEditingController),

        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              backgroundColor: Theme.of(context).colorScheme.primary,
            ),
            onPressed: () {
              context.read<NoteDataBase>().addNote(textEditingController.text);
              Navigator.pop(context);
              textEditingController.clear();
            },
            child: Text(
              'Create',
              style: TextStyle(
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  //read
  void readNote() {
    context.read<NoteDataBase>().fetchNotes();
  }

  //update
  void updateNote(Note note) {
    textEditingController.text = note.text;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),

        title: Text('Update Note'),
        content: TextField(controller: textEditingController),

        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              backgroundColor: Theme.of(context).colorScheme.primary,
            ),

            onPressed: () {
              context.read<NoteDataBase>().updateNote(
                note.id,
                textEditingController.text,
              );
              Navigator.pop(context);
              textEditingController.clear();
            },
            child: Text(
              'Update',
              style: TextStyle(
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  //delete
  void deleteNote(int id) {
    context.read<NoteDataBase>().deleteNote(id);
  }

  @override
  Widget build(BuildContext context) {
    //access data
    final noteDataBase = context.watch<NoteDataBase>();
    List<Note> currentNote = noteDataBase.currentNotes;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,

      drawer: MyDrawer(),

      floatingActionButton: FloatingActionButton(
        onPressed: () => createNote(),
        child: Icon(
          Icons.add,
          color: Theme.of(context).colorScheme.inversePrimary,
        ),
      ),

      // body: ListView.builder(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 25),
            child: Text(
              'Notes',
              style: GoogleFonts.dmSerifText(
                fontSize: 48,
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: currentNote.length,
              itemBuilder: (context, index) => NoteTile(
                text: currentNote[index].text,
                onEditPressed: () => updateNote(currentNote[index]),
                onDeletePressed: () => deleteNote(currentNote[index].id),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

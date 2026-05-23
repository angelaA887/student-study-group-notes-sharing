import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../services/bookmark_service.dart';
import '../services/notes_service.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() =>
      _NotesScreenState();
}

class _NotesScreenState
    extends State<NotesScreen> {

  final NotesService notesService =
  NotesService();

  final TextEditingController titleController =
  TextEditingController();

  final TextEditingController contentController =
  TextEditingController();

  void showNoteDialog({
    String? id,
    String? oldTitle,
    String? oldContent,
  }) {

    if (oldTitle != null) {
      titleController.text = oldTitle;
    }

    if (oldContent != null) {
      contentController.text = oldContent;
    }

    showDialog(
      context: context,

      builder: (context) {

        return AlertDialog(

          title: Text(
            id == null
                ? "Add Note"
                : "Edit Note",
          ),

          content: Column(
            mainAxisSize: MainAxisSize.min,

            children: [

              TextField(
                controller: titleController,

                decoration:
                const InputDecoration(
                  labelText: "Title",
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: contentController,

                decoration:
                const InputDecoration(
                  labelText: "Content",
                ),
              ),
            ],
          ),

          actions: [

            ElevatedButton(

              onPressed: () async {

                final navigator =
                Navigator.of(context);

                if (id == null) {

                  await notesService.addNote(
                    titleController.text,
                    contentController.text,
                  );

                } else {

                  await notesService.updateNote(
                    id,
                    titleController.text,
                    contentController.text,
                  );
                }

                titleController.clear();
                contentController.clear();

                if (!mounted) return;

                navigator.pop();
              },

              child: Text(
                id == null
                    ? "Add"
                    : "Update",
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      floatingActionButton:
      FloatingActionButton(

        child: const Icon(Icons.add),

        onPressed: () {
          showNoteDialog();
        },
      ),

      body: StreamBuilder<QuerySnapshot>(

        stream: FirebaseFirestore.instance
            .collection('notes')
            .orderBy(
          'createdAt',
          descending: true,
        )
            .snapshots(),

        builder: (context, snapshot) {

          if (snapshot.hasError) {

            return const Center(
              child: Text(
                "Error loading notes",
              ),
            );
          }

          if (!snapshot.hasData) {

            return const Center(
              child:
              CircularProgressIndicator(),
            );
          }

          final notes = snapshot.data!.docs;

          if (notes.isEmpty) {

            return const Center(
              child: Text(
                "No notes yet",
              ),
            );
          }

          return ListView.builder(

            itemCount: notes.length,

            itemBuilder: (context, index) {

              final note = notes[index];

              return Card(

                margin:
                const EdgeInsets.all(10),

                child: ListTile(

                  title:
                  Text(note['title']),

                  subtitle:
                  Text(note['content']),

                  trailing: Row(
                    mainAxisSize:
                    MainAxisSize.min,

                    children: [

                      IconButton(

                        icon:
                        const Icon(Icons.edit),

                        onPressed: () {

                          showNoteDialog(
                            id: note.id,
                            oldTitle:
                            note['title'],
                            oldContent:
                            note['content'],
                          );
                        },
                      ),

                      IconButton(

                        icon:
                        const Icon(Icons.bookmark),

                        onPressed: () async {

                          final messenger =
                          ScaffoldMessenger.of(context);

                          await BookmarkService()
                              .saveBookmark(

                            note['title'],
                            note['content'],
                          );

                          if (!mounted) return;

                          messenger.showSnackBar(

                            const SnackBar(
                              content:
                              Text("Bookmarked"),
                            ),
                          );
                        },
                      ),

                      IconButton(

                        icon: const Icon(
                          Icons.delete,
                        ),

                        onPressed: () async {

                          await notesService
                              .deleteNote(
                            note.id,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
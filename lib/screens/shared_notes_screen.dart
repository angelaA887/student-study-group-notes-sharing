import 'package:flutter/material.dart';

class SharedNotesScreen extends StatelessWidget {
  const SharedNotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notes = [
      {'title': 'Calculus II Summary', 'author': 'Alice', 'type': 'PDF'},
      {'title': 'Intro to Psychology Notes', 'author': 'Bob', 'type': 'DOCX'},
      {'title': 'Physics Lab Report Template', 'author': 'Charlie', 'type': 'PDF'},
      {'title': 'History of Art - Week 4', 'author': 'Diana', 'type': 'PDF'},
    ];

    return Scaffold(
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index) {
          final note = notes[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: Icon(
                note['type'] == 'PDF' ? Icons.picture_as_pdf : Icons.description,
                color: Colors.redAccent,
              ),
              title: Text(note['title']!),
              subtitle: Text('Shared by ${note['author']}'),
              trailing: IconButton(
                icon: const Icon(Icons.download),
                onPressed: () {},
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        tooltip: 'Upload Note',
        child: const Icon(Icons.upload_file),
      ),
    );
  }
}

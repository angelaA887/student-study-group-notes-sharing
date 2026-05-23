import 'package:cloud_firestore/cloud_firestore.dart';

class NotesService {

  final CollectionReference notesCollection =
  FirebaseFirestore.instance.collection('notes');

  Future addNote(
      String title,
      String content,
      ) async {

    return await notesCollection.add({

      'title': title,
      'content': content,
      'createdAt': Timestamp.now(),
    });
  }

  Future updateNote(
      String id,
      String title,
      String content,
      ) async {

    return await notesCollection.doc(id).update({

      'title': title,
      'content': content,
    });
  }

  Future deleteNote(String id) async {

    return await notesCollection.doc(id).delete();
  }
}
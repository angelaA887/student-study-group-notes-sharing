import 'package:cloud_firestore/cloud_firestore.dart';

class GroupService {

  final CollectionReference groupsCollection =
  FirebaseFirestore.instance.collection('groups');

  Future createGroup(
      String groupName,
      ) async {

    return await groupsCollection.add({

      'groupName': groupName,

      'members': [],

      'createdAt': Timestamp.now(),
    });
  }

  Future joinGroup(
      String groupId,
      String userName,
      ) async {

    return await groupsCollection
        .doc(groupId)
        .update({

      'members':
      FieldValue.arrayUnion(
        [userName],
      ),
    });
  }
}
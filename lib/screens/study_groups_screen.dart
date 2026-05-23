import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../services/group_service.dart';

class StudyGroupsScreen
    extends StatefulWidget {

  const StudyGroupsScreen({super.key});

  @override
  State<StudyGroupsScreen> createState() =>
      _StudyGroupsScreenState();
}

class _StudyGroupsScreenState
    extends State<StudyGroupsScreen> {

  final GroupService groupService =
  GroupService();

  final TextEditingController
  groupController =
  TextEditingController();

  void showCreateGroupDialog() {

    showDialog(

      context: context,

      builder: (context) {

        return AlertDialog(

          title:
          const Text("Create Group"),

          content: TextField(

            controller: groupController,

            decoration:
            const InputDecoration(
              labelText: "Group Name",
            ),
          ),

          actions: [

            ElevatedButton(

              onPressed: () async {

                final navigator =
                Navigator.of(context);

                await groupService.createGroup(
                  groupController.text,
                );

                groupController.clear();

                if (!mounted) return;

                navigator.pop();
              },

              child:
              const Text("Create"),
            ),
          ],
        );
      },
    );
  }

  void showMembersDialog(
      List members,
      ) {

    showDialog(

      context: context,

      builder: (_) {

        return AlertDialog(

          title:
          const Text("Group Members"),

          content: SizedBox(

            width: double.maxFinite,

            child: members.isEmpty

                ? const Text(
                "No members yet")

                : ListView.builder(

              shrinkWrap: true,

              itemCount:
              members.length,

              itemBuilder:
                  (context, index) {

                return ListTile(

                  leading:
                  const Icon(
                    Icons.person,
                  ),

                  title:
                  Text(
                    members[index],
                  ),
                );
              },
            ),
          ),

          actions: [

            TextButton(

              onPressed: () {

                Navigator.pop(context);
              },

              child:
              const Text("Close"),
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

        child:
        const Icon(Icons.add),

        onPressed: () {

          showCreateGroupDialog();
        },
      ),

      body:
      StreamBuilder<QuerySnapshot>(

        stream:
        FirebaseFirestore.instance
            .collection('groups')
            .orderBy(
          'createdAt',
          descending: true,
        )
            .snapshots(),

        builder:
            (context, snapshot) {

          if (snapshot.hasError) {

            return const Center(
              child:
              Text("Error"),
            );
          }

          if (!snapshot.hasData) {

            return const Center(
              child:
              CircularProgressIndicator(),
            );
          }

          final groups =
              snapshot.data!.docs;

          if (groups.isEmpty) {

            return const Center(
              child:
              Text("No Groups Yet"),
            );
          }

          return ListView.builder(

            itemCount:
            groups.length,

            itemBuilder:
                (context, index) {

              final group =
              groups[index];

              List members =
              group['members'];

              return Card(

                margin:
                const EdgeInsets.all(10),

                child: ListTile(

                  title:
                  Text(
                    group['groupName'],
                  ),

                  subtitle:
                  Text(
                    "${members.length} members",
                  ),

                  trailing: Row(

                    mainAxisSize:
                    MainAxisSize.min,

                    children: [

                      IconButton(

                        icon:
                        const Icon(
                          Icons.group,
                        ),

                        onPressed: () {

                          showMembersDialog(
                            members,
                          );
                        },
                      ),

                      ElevatedButton(

                        onPressed:
                            () async {

                          await groupService
                              .joinGroup(
                            group.id,
                            "Student User",
                          );
                        },

                        child:
                        const Text(
                          "Join",
                        ),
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
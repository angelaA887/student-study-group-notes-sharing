import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/auth_service.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {

  final AuthService auth =
  AuthService();

  final User? user =
      FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title:
        const Text("My Profile"),

        actions: [

          IconButton(

            icon:
            const Icon(Icons.logout),

            onPressed: () async {

              final navigator =
              Navigator.of(context);

              await auth.signOut();

              if (!mounted) return;

              navigator.pushReplacement(

                MaterialPageRoute(
                  builder: (_) =>
                  const LoginScreen(),
                ),
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(

        child: Padding(

          padding:
          const EdgeInsets.all(20),

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              const Center(

                child: CircleAvatar(

                  radius: 50,

                  child: Icon(
                    Icons.person,
                    size: 50,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Center(

                child: Text(

                  user?.email ??
                      "No Email",

                  style:
                  const TextStyle(

                    fontSize: 22,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const Text(

                "Settings",

                style: TextStyle(

                  fontSize: 20,

                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const Divider(),

              ListTile(

                leading:
                const Icon(Icons.email),

                title:
                const Text("Email"),

                subtitle:
                Text(
                  user?.email ?? '',
                ),
              ),

              ListTile(

                leading:
                const Icon(Icons.lock),

                title:
                const Text(
                  "Change Password",
                ),

                onTap: () {

                  final controller =
                  TextEditingController();

                  showDialog(

                    context: context,

                    builder: (_) {

                      return AlertDialog(

                        title:
                        const Text(
                          "Change Password",
                        ),

                        content:
                        TextField(

                          controller:
                          controller,

                          obscureText: true,

                          decoration:
                          const InputDecoration(
                            labelText:
                            "New Password",
                          ),
                        ),

                        actions: [

                          ElevatedButton(

                            onPressed:
                                () async {

                              final navigator =
                              Navigator.of(
                                context,
                              );

                              final messenger =
                              ScaffoldMessenger.of(
                                context,
                              );

                              await auth
                                  .changePassword(
                                controller.text,
                              );

                              if (!mounted) return;

                              navigator.pop();

                              messenger
                                  .showSnackBar(

                                const SnackBar(

                                  content:
                                  Text(
                                    "Password Updated",
                                  ),
                                ),
                              );
                            },

                            child:
                            const Text("Save"),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),

              ListTile(

                leading:
                const Icon(
                  Icons.delete,
                  color: Colors.red,
                ),

                title:
                const Text(

                  "Delete Account",

                  style: TextStyle(
                    color: Colors.red,
                  ),
                ),

                onTap: () async {

                  final messenger =
                  ScaffoldMessenger.of(
                    context,
                  );

                  await auth.deleteAccount();

                  if (!mounted) return;

                  messenger.showSnackBar(

                    const SnackBar(

                      content:
                      Text(
                        "Account Deleted",
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              SizedBox(

                width: double.infinity,

                child: ElevatedButton(

                  style:
                  ElevatedButton.styleFrom(

                    backgroundColor:
                    Colors.redAccent,

                    foregroundColor:
                    Colors.white,
                  ),

                  onPressed: () async {

                    final navigator =
                    Navigator.of(context);

                    await auth.signOut();

                    if (!mounted) return;

                    navigator.pushReplacement(

                      MaterialPageRoute(
                        builder: (_) =>
                        const LoginScreen(),
                      ),
                    );
                  },

                  child:
                  const Text("Log Out"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
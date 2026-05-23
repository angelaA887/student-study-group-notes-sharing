import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  // REGISTER
  Future registerWithEmailAndPassword(
      String email,
      String password,
      String name,
      ) async {

    try {

      UserCredential result =
      await _auth
          .createUserWithEmailAndPassword(

        email: email,
        password: password,
      );

      User? user = result.user;

      await FirebaseFirestore.instance
          .collection('users')
          .doc(user!.uid)
          .set({

        'name': name,
        'email': email,
      });

      return user;

    } on FirebaseAuthException catch (e) {

      return e.message;

    } catch (e) {

      return null;
    }
  }

  // LOGIN
  Future<String?> signInWithEmailAndPassword(
      String email,
      String password,
      ) async {

    try {

      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return null;

    } on FirebaseAuthException catch (e) {

      if (e.code == 'user-not-found') {

        return "No user found";

      } else if (e.code == 'wrong-password') {

        return "Wrong password";

      } else if (e.code == 'invalid-email') {

        return "Invalid email";

      } else {

        return e.message;
      }

    } catch (e) {

      return "Login failed";
    }
  }

  // LOGOUT
  Future signOut() async {

    await _auth.signOut();
  }

  // CHANGE PASSWORD
  Future changePassword(
      String newPassword,
      ) async {

    try {

      User? user =
          FirebaseAuth.instance.currentUser;

      await user!.updatePassword(
        newPassword,
      );

      return "Password Updated";

    } catch (e) {

      return "Failed";
    }
  }

  // DELETE ACCOUNT
  Future deleteAccount() async {

    try {

      User? user =
          FirebaseAuth.instance.currentUser;

      await FirebaseFirestore.instance
          .collection('users')
          .doc(user!.uid)
          .delete();

      await user.delete();

      return "Deleted";

    } catch (e) {

      return "Failed";
    }
  }
}
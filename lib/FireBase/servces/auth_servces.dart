import 'package:firebase_auth/firebase_auth.dart';

class AuthServices {

  static Future createAccount(String email, String password, String Name) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      await credential.user!.updateDisplayName(Name); // 👈 إضافة await
      await credential.user!.reload(); // 👈 عشان يتحدث فورًا

    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw "The password provided is too weak.";
      } else if (e.code == 'email-already-in-use') {
        throw "The account already exists for that email.";
      }
    } catch (e) {
      rethrow;
    }
  }
}
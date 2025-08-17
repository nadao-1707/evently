import 'package:firebase_auth/firebase_auth.dart';
import 'package:evently/base.dart';

abstract class LoginConnector implements BaseConnector {
  onSuccess();
  onFail(String message);
  goToSignUp();
}

class LoginViewModel extends BaseViewModel<LoginConnector> {
  signIn(
    String email,
    String password,
  ) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      connector!.onSuccess();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        connector!.onFail('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        connector!.onFail('Wrong password provided.');
      } else {
        connector!.onFail('Authentication failed: ${e.code}');
      }
    } catch (e) {
      connector!.onFail('Unexpected error occurred + $e');
    }
  }
}
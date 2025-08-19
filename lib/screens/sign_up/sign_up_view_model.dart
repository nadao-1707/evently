import 'package:evently/base.dart';
import 'package:evently/firebase/user_provider.dart';
import 'package:evently/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class SignUpConnector extends BaseConnector {
  onSuccess();
  onFail(String message);
  toggleLanguage(int index);
}

class SignUpViewModel extends BaseViewModel<SignUpConnector> {
  final UserProvider _provider=UserProvider();
  bool hideText = true;

  toggleHidden(){
    hideText = !hideText;
    notifyListeners();
  }

  createUser(UserModel user, String uid) async {
    var reference = await _provider.getUsersCollection().doc(uid).set(user);
    return reference;
  }

  signUp(UserModel user, String password) async {
    try {
      UserCredential credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: user.email,
            password: password,
          );
      createUser(user, credential.user!.uid);
      connector!.onSuccess();
    } on FirebaseAuthException catch (e) {
      if (e.code == "weak-password") {
        connector!.onFail("The password provided is too weak");
      } else if (e.code == "email-already-in-use") {
        connector!.onFail("An account already exists with this email");
      }
    } catch (e) {
      connector!.onFail(e.toString());
    }
  }
}

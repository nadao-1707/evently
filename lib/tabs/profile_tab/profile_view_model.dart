import 'package:evently/base.dart';
import 'package:evently/firebase/user_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class ProfileConnecter extends BaseConnector {
  onSuccess(UserProvider provider);
  onFail(String message);
}

class ProfileViewModel extends BaseViewModel<ProfileConnecter> {
  logout() async {
    try {
      await FirebaseAuth.instance.signOut();
      connector!.onSuccess;
    } on FirebaseAuthException catch (e) {
      connector!.onFail('Logout failed: ${e.code}');
    } catch (e) {
      connector!.onFail('Unexpected error occurred: $e');
    }
  }
}

import 'package:avaneh/data/models/auth/create_user_req.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthFirebaseService {
  Future<void> signin();
  Future<Either> signup(CreateUserReq createUserReq);
}

class AuthFirebaseServiceImpl extends AuthFirebaseService {
  @override
  Future<void> signin() async {}

  @override
  Future<Either> signup(CreateUserReq createUserReq) async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: createUserReq.email,
        password: createUserReq.password,
      );
      return Right('Signup was Successful');
    } on FirebaseAuthException catch (e) {
      String message = '';

      if(e.code == 'weak-password'){
        message = 'The password is too weak';
      }else if(e.code ==  'email -already-in-use'){
        message = 'An account already exists with that email.';
      }

      return Left(message);
    }
  }
}

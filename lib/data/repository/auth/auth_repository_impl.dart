import 'package:avaneh/data/models/auth/create_user_req.dart';
import 'package:avaneh/data/sources/auth/auth_firebase_service.dart';
import 'package:avaneh/domain/repository/auth/auth.dart';
import 'package:avaneh/service_locator.dart';

class AuthRepositoryImpl extends AuthRepository {
  @override
  Future<void> signin() {

  }

  @override
  Future<void> signup(CreateUserReq  createUserReq) async {
    await sl<AuthFirebaseService>().signup(createUserReq){

    }
  }

}
import 'package:avaneh/data/models/auth/create_user_req.dart';
import 'package:avaneh/data/sources/auth/auth_firebase_service.dart';
import 'package:avaneh/domain/repository/auth/auth.dart';
import 'package:avaneh/service_locator.dart';
import 'package:dartz/dartz.dart';

class AuthRepositoryImpl extends AuthRepository {
  @override
  Future<void> signin() async {

  }

  @override
  Future<Either> signup(CreateUserReq  createUserReq) async {
    return await sl<AuthFirebaseService>().signup(createUserReq);
  }

}
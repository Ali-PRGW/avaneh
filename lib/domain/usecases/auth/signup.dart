import 'package:avaneh/core/usecase/usecase.dart';
import 'package:avaneh/data/models/auth/create_user_req.dart';
import 'package:avaneh/domain/repository/auth/auth.dart';
import 'package:avaneh/service_locator.dart';
import 'package:dartz/dartz.dart';

class SignupUseCase implements Usecase<Either,CreateUserReq> {
  @override
  Future<Either> call({CreateUserReq ? params}) async{
    return sl<AuthRepository>().signup(params!);
  }
}
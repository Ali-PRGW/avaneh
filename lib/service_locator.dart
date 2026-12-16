import 'package:avaneh/data/repository/auth/auth_repository_impl.dart';
import 'package:avaneh/data/sources/auth/auth_firebase_service.dart';
import 'package:avaneh/domain/repository/auth/auth.dart';
import 'package:avaneh/domain/usecases/auth/signup.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  sl.registerSingleton<AuthFirebaseService>(AuthFirebaseServiceImpl());

  sl.registerSingleton<AuthRepository>(AuthRepositoryImpl());

  sl.registerSingleton<SignupUseCase>(SignupUseCase());
}

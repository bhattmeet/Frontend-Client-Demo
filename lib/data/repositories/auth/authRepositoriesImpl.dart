import '../../models/responses/BaseResponse.dart';
import '../../models/responses/LoginResponse.dart';
import '../../models/responses/SignUpResponse.dart';
import '../../dataSources/remote/authRemoteDataSource.dart';
import 'authRepository.dart';

class AuthRepositoriesImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;

  AuthRepositoriesImpl({required this.authRemoteDataSource});

  @override
  Future<BaseResponse<LoginResponse>> login(String email, String password) async {
    return await authRemoteDataSource.login(email, password);
  }

  @override
  Future<BaseResponse<SignUpResponse>> signUp(String email, String password, String userName, String cookingLevel) async {
    return await authRemoteDataSource.signUp(email, password, userName, cookingLevel);
  }
}
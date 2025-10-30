import 'package:dishdiscover/data/models/responses/BaseResponse.dart';
import 'package:dishdiscover/data/models/responses/LoginResponse.dart';
import '../../../data/repositories/auth/authRepository.dart';

class LoginUseCase {
  final AuthRepository authRepository;

  LoginUseCase({required this.authRepository});

  Future<BaseResponse<LoginResponse>> execute(String email, String password) async {
    return await authRepository.login(email, password);
  }
}
import 'package:dishdiscover/data/models/responses/BaseResponse.dart';
import 'package:dishdiscover/data/models/responses/LoginResponse.dart';
import 'package:dishdiscover/data/models/responses/SignUpResponse.dart';

import '../../../data/repositories/auth/authRepository.dart';

class SignUpUseCase {
  final AuthRepository authRepository;

  SignUpUseCase({required this.authRepository});

  Future<BaseResponse<SignUpResponse>> execute(String email, String password, String userName, String cookingLevel) async {
    return await authRepository.signUp(email, password, userName, cookingLevel);
  }
}
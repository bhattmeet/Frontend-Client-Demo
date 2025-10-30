import 'package:dishdiscover/data/models/responses/BaseResponse.dart';
import 'package:dishdiscover/data/models/responses/LoginResponse.dart';
import 'package:dishdiscover/data/models/responses/SignUpResponse.dart';

abstract class AuthRepository {
  Future<BaseResponse<LoginResponse>> login(String email, String password);
  Future<BaseResponse<SignUpResponse>> signUp(String email, String password, String userName, String cookingLevel);
}
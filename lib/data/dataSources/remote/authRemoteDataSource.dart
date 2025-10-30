import 'package:dishdiscover/core/network/apiClient.dart';
import 'package:dishdiscover/core/network/apiEndPoints.dart';
import 'package:dishdiscover/data/models/requests/SignUpRequest.dart';
import 'package:dishdiscover/data/models/responses/BaseResponse.dart';
import 'package:dishdiscover/data/models/responses/LoginResponse.dart';
import 'package:dishdiscover/data/models/responses/SignUpResponse.dart';
import '../../models/requests/LoginRequest.dart';

abstract class AuthRemoteDataSource {
  Future<BaseResponse<LoginResponse>> login(String email, String password);
  Future<BaseResponse<SignUpResponse>> signUp(String email, String password, String userName, String cookingLevel);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<BaseResponse<LoginResponse>> login(String email, String password) async {
    final loginRequest = LoginRequest(email: email, password: password);
    final response = await apiClient.post(ApiEndPoints.login, body: loginRequest.toJson());
    return BaseResponse.fromJson(response.data, (json) => LoginResponse.fromJson(json));
  }

  @override
  Future<BaseResponse<SignUpResponse>> signUp(String email, String password, String userName, String cookingLevel) async {
    final signUpRequest = SignUpRequest(email: email, password: password, userName: userName, cookingLevel: cookingLevel);
    final response = await apiClient.post(ApiEndPoints.signUp, body: signUpRequest);
    return BaseResponse.fromJson(response.data, (json) => SignUpResponse.fromJson(json));
  }

}
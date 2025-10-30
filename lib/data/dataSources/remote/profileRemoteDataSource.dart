import '../../../core/network/apiClient.dart';
import '../../../core/network/apiEndPoints.dart';
import '../../models/responses/UserProfileResponse.dart';
import '../../models/responses/BaseResponse.dart';

abstract class ProfileRemoteDataSource {
  Future<BaseResponse<UserProfileResponse>> getProfile();
  // Future<BaseResponse<UserProfileResponse>> updateProfile(
  //   String name,
  //   String email,
  //   String phoneNumber,
  //   String address,
  //   String bio,
  // );
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final ApiClient apiClient;

  ProfileRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<BaseResponse<UserProfileResponse>> getProfile() async {
    final response = await apiClient.get(ApiEndPoints.getProfile);
    return BaseResponse<UserProfileResponse>.fromJson(
      response.data,
      (json) => UserProfileResponse.fromJson(json),
    );
  }

  // @override
  // Future<BaseResponse<UserProfileResponse>> updateProfile(
  //   String name,
  //   String email,
  //   // String phoneNumber,
  //   // String address,
  //   // String bio,
  // ) async {
  //   final response = await apiClient.put(
  //     ApiEndPoints.updateProfile,
  //     data: {
  //       "name": name,
  //       "email": email,
  //       // "phoneNumber": phoneNumber,
  //       // "address": address,
  //       // "bio": bio,
  //     },
  //   );
  //   return BaseResponse<UserProfileResponse>.fromJson(
  //     response.data,
  //     (json) => UserProfileResponse.fromJson(json),
  //   );
  // }
}
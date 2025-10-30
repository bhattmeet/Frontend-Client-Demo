import '../../models/responses/BaseResponse.dart';
import '../../models/responses/UserProfileResponse.dart';

abstract class ProfileRepository {
  Future<BaseResponse<UserProfileResponse>> getProfile();
  // Future<BaseResponse<UserProfileResponse>> updateProfile(
  //   String name,
  //   String email,
  //   String phoneNumber,
  //   String address,
  //   String bio,
  // );
}
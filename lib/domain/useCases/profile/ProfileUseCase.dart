import 'package:dishdiscover/data/models/responses/BaseResponse.dart';
import 'package:dishdiscover/data/models/responses/UserProfileResponse.dart';

import '../../../data/repositories/profile/profileRepository.dart';

class ProfileUseCase {
  final ProfileRepository profileRepository;

  ProfileUseCase({required this.profileRepository});

  Future<BaseResponse<UserProfileResponse>> getProfile() async {
    return await profileRepository.getProfile();
  }

  Future<void> updateUserProfile(String userId, Map<String, dynamic> profileData) async {}

  Future<void> deleteUserProfile(String userId) async {}
}
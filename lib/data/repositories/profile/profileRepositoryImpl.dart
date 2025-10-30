import '../../models/responses/BaseResponse.dart';
import '../../models/responses/UserProfileResponse.dart';
import 'profileRepository.dart';
import '../../dataSources/remote/profileRemoteDataSource.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource profileRemoteDataSource;
  // final ProfileLocalDataSource _localDataSource;

  ProfileRepositoryImpl({required this.profileRemoteDataSource});

  @override
  Future<BaseResponse<UserProfileResponse>> getProfile() async {
    return await profileRemoteDataSource.getProfile();
  }

// @override
// Future<void> updateProfile(UserProfileResponse profile) async {
//   await profileRemoteDataSource.updateProfile(profile.userName, profile.email);
//   // await _localDataSource.saveProfile(profile);
// }
}

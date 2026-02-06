import '../../domain/entity/user_entity.dart';
import '../../domain/entity/profile_edit_entity.dart';
import '../../domain/entity/profile_image_entity.dart';
import '../../domain/entity/presigned_url_entity.dart';
import '../../domain/repository/user_repository.dart';
import '../data_source/user_data_source.dart';
import '../mapper/user_mapper.dart';

class UserRepositoryImpl implements UserRepository {
  final UserDataSource _dataSource;

  UserRepositoryImpl(this._dataSource);

  @override
  Future<UserEntity> fetchMyProfile() async {
    final response = await _dataSource.fetchMyProfile();
    return UserMapper.toUserEntity(response.data);
  }

  @override
  Future<UserEntity> fetchUserProfile(int userId) async {
    final response = await _dataSource.fetchUserProfile(userId);
    return UserMapper.toUserEntity(response.data);
  }

  @override
  Future<ProfileEditEntity> editProfile({
    String? nickname,
    String? comment,
  }) async {
    final response = await _dataSource.editProfile(
      nickname: nickname,
      comment: comment,
    );
    return UserMapper.toProfileEditEntity(response.data);
  }

  @override
  Future<ProfileImageEntity> updateProfileImage({
    required String key,
  }) async {
    final response = await _dataSource.updateProfileImage(key: key);
    return UserMapper.toProfileImageEntity(response.data);
  }

  @override
  Future<PresignedUrlEntity> getPresignedUrl({
    required String contentType,
    required String folder,
  }) async {
    final response = await _dataSource.getPresignedUrl(
      contentType: contentType,
      folder: folder,
    );
    return UserMapper.toPresignedUrlEntity(response.data);
  }

  @override
  Future<bool> checkNicknameAvailability(String nickname) async {
    return _dataSource.fetchNicknameAvailability(nickname);
  }
}

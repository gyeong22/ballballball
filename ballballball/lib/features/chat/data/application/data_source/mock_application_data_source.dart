// import '../dto/application_detail_dto.dart';
// import '../dto/application_list_dto.dart';
// import 'application_data_source.dart';
//
// /// Mock 가입요청 Data Source
// class MockApplicationDataSource implements ApplicationDataSource {
//   // Mock 데이터 저장소
//   final List<_MockApplication> _applications = [
//     _MockApplication(
//       applicationId: 1,
//       companionId: 1,
//       userId: 5,
//       nickname: '야구좋아',
//       age: 27,
//       gender: 'MALE',
//       profileImage: '',
//       message: '안녕하세요! 저도 같이 가고 싶어요. 야구 좋아하는 20대 남자입니다!',
//       createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
//     ),
//     _MockApplication(
//       applicationId: 2,
//       companionId: 1,
//       userId: 6,
//       nickname: '응원단장',
//       age: 32,
//       gender: 'FEMALE',
//       profileImage: '',
//       message: '응원 열심히 하고 싶습니다! 같이 가요~',
//       createdAt: DateTime.now().subtract(const Duration(hours: 2)),
//     ),
//     _MockApplication(
//       applicationId: 3,
//       companionId: 1,
//       userId: 7,
//       nickname: '직관러',
//       age: 24,
//       gender: 'MALE',
//       profileImage: '',
//       message: '혼자 직관하기 심심했는데 같이 가면 좋겠어요!',
//       createdAt: DateTime.now().subtract(const Duration(hours: 5)),
//     ),
//   ];
//
//   @override
//   Future<ApplicationListResponseDto> getApplicationList(int companionId) async {
//     await Future.delayed(const Duration(milliseconds: 500));
//
//     final filtered =
//         _applications.where((a) => a.companionId == companionId).toList();
//
//     return ApplicationListResponseDto(
//       success: true,
//       code: 'SUCCESS',
//       message: null,
//       data: ApplicationListDataDto(
//         applications: filtered
//             .map((a) => ApplicationListItemDto(
//                   applicationId: a.applicationId,
//                   applicantUser: ApplicantUserSimpleDto(
//                     userId: a.userId,
//                     nickname: a.nickname,
//                   ),
//                   createdAt: a.createdAt,
//                 ))
//             .toList(),
//       ),
//     );
//   }
//
//   @override
//   Future<ApplicationDetailResponseDto> getApplicationDetail(
//       int applicationId) async {
//     await Future.delayed(const Duration(milliseconds: 300));
//
//     final app = _applications.firstWhere(
//       (a) => a.applicationId == applicationId,
//       orElse: () => throw Exception('Application not found'),
//     );
//
//     return ApplicationDetailResponseDto(
//       success: true,
//       code: 'SUCCESS',
//       message: null,
//       data: ApplicationDetailDto(
//         applicationId: app.applicationId,
//         createdAt: app.createdAt,
//         message: app.message,
//         companion: CompanionSimpleDto(
//           companionId: app.companionId,
//           title: '야구장 같이 가요',
//         ),
//         applicantUser: ApplicantUserDetailDto(
//           userId: app.userId,
//           nickname: app.nickname,
//           age: app.age,
//           gender: app.gender,
//           profileImage: app.profileImage,
//         ),
//       ),
//     );
//   }
//
//   @override
//   Future<void> approveApplication(int applicationId) async {
//     await Future.delayed(const Duration(milliseconds: 300));
//     _applications.removeWhere((a) => a.applicationId == applicationId);
//   }
//
//   @override
//   Future<void> rejectApplication(int applicationId) async {
//     await Future.delayed(const Duration(milliseconds: 300));
//     _applications.removeWhere((a) => a.applicationId == applicationId);
//   }
// }
//
// /// Mock 데이터 클래스
// class _MockApplication {
//   final int applicationId;
//   final int companionId;
//   final int userId;
//   final String nickname;
//   final int age;
//   final String gender;
//   final String profileImage;
//   final String message;
//   final DateTime createdAt;
//
//   _MockApplication({
//     required this.applicationId,
//     required this.companionId,
//     required this.userId,
//     required this.nickname,
//     required this.age,
//     required this.gender,
//     required this.profileImage,
//     required this.message,
//     required this.createdAt,
//   });
// }

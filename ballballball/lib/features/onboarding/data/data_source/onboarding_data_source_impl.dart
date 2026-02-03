import 'package:dio/dio.dart';
import '../dto/onboarding_dto.dart';
import 'onboarding_data_source.dart';

/// 온보딩 DataSource 실제 API 구현
class OnboardingDataSourceImpl implements OnboardingDataSource {
  final Dio _dio;

  OnboardingDataSourceImpl(this._dio);

  @override
  Future<List<OnboardingQuestionDto>> fetchQuestions() async {
    final response = await _dio.get('/api/v1/onboarding/questions');

    // API 응답 구조:
    // {
    //   "success": true,
    //   "code": "SUCCESS",
    //   "message": null,
    //   "data": [ {...}, {...} ]
    // }

    final data = response.data['data'] as List<dynamic>;
    return data
        .map((json) => OnboardingQuestionDto.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<OnboardingSubmitResponseDto> submitAnswer({
    required int questionId,
    required List<int> optionIds,
  }) async {
    final response = await _dio.post(
      '/api/v1/onboarding/submit',
      data: {
        'questionId': questionId,
        'optionIds': optionIds,
      },
    );

    // API 응답 구조:
    // {
    //   "success": true,
    //   "code": "SUCCESS",
    //   "message": null,
    //   "data": {
    //     "companionSurveyCompleted": true,
    //     "token": { ... }
    //   }
    // }

    final data = response.data['data'] as Map<String, dynamic>;
    return OnboardingSubmitResponseDto.fromJson(data);
  }
}

class ApiResponseDto<T> {
  final bool success;
  final String code;
  final String message;
  final T data;

  const ApiResponseDto({
    required this.success,
    required this.code,
    required this.message,
    required this.data,
  });

  factory ApiResponseDto.fromJson(
    Map<String, dynamic> json,
    T Function(Object? data) fromData,
  ) {
    return ApiResponseDto(
      success: json['success'] as bool? ?? false,
      code: json['code'] as String? ?? '',
      message: json['message'] as String? ?? '',
      data: fromData(json['data']),
    );
  }

  Map<String, dynamic> toJson(Object Function(T data) toData) {
    return {
      'success': success,
      'code': code,
      'message': message,
      'data': toData(data),
    };
  }
}

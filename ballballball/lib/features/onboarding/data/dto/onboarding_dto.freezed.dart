// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OnboardingOptionDto _$OnboardingOptionDtoFromJson(Map<String, dynamic> json) {
  return _OnboardingOptionDto.fromJson(json);
}

/// @nodoc
mixin _$OnboardingOptionDto {
  int get optionId => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;
  String get valueCode => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OnboardingOptionDtoCopyWith<OnboardingOptionDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OnboardingOptionDtoCopyWith<$Res> {
  factory $OnboardingOptionDtoCopyWith(
          OnboardingOptionDto value, $Res Function(OnboardingOptionDto) then) =
      _$OnboardingOptionDtoCopyWithImpl<$Res, OnboardingOptionDto>;
  @useResult
  $Res call({int optionId, String label, String valueCode});
}

/// @nodoc
class _$OnboardingOptionDtoCopyWithImpl<$Res, $Val extends OnboardingOptionDto>
    implements $OnboardingOptionDtoCopyWith<$Res> {
  _$OnboardingOptionDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? optionId = null,
    Object? label = null,
    Object? valueCode = null,
  }) {
    return _then(_value.copyWith(
      optionId: null == optionId
          ? _value.optionId
          : optionId // ignore: cast_nullable_to_non_nullable
              as int,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      valueCode: null == valueCode
          ? _value.valueCode
          : valueCode // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OnboardingOptionDtoImplCopyWith<$Res>
    implements $OnboardingOptionDtoCopyWith<$Res> {
  factory _$$OnboardingOptionDtoImplCopyWith(_$OnboardingOptionDtoImpl value,
          $Res Function(_$OnboardingOptionDtoImpl) then) =
      __$$OnboardingOptionDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int optionId, String label, String valueCode});
}

/// @nodoc
class __$$OnboardingOptionDtoImplCopyWithImpl<$Res>
    extends _$OnboardingOptionDtoCopyWithImpl<$Res, _$OnboardingOptionDtoImpl>
    implements _$$OnboardingOptionDtoImplCopyWith<$Res> {
  __$$OnboardingOptionDtoImplCopyWithImpl(_$OnboardingOptionDtoImpl _value,
      $Res Function(_$OnboardingOptionDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? optionId = null,
    Object? label = null,
    Object? valueCode = null,
  }) {
    return _then(_$OnboardingOptionDtoImpl(
      optionId: null == optionId
          ? _value.optionId
          : optionId // ignore: cast_nullable_to_non_nullable
              as int,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      valueCode: null == valueCode
          ? _value.valueCode
          : valueCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OnboardingOptionDtoImpl implements _OnboardingOptionDto {
  const _$OnboardingOptionDtoImpl(
      {required this.optionId, required this.label, required this.valueCode});

  factory _$OnboardingOptionDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$OnboardingOptionDtoImplFromJson(json);

  @override
  final int optionId;
  @override
  final String label;
  @override
  final String valueCode;

  @override
  String toString() {
    return 'OnboardingOptionDto(optionId: $optionId, label: $label, valueCode: $valueCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnboardingOptionDtoImpl &&
            (identical(other.optionId, optionId) ||
                other.optionId == optionId) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.valueCode, valueCode) ||
                other.valueCode == valueCode));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, optionId, label, valueCode);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OnboardingOptionDtoImplCopyWith<_$OnboardingOptionDtoImpl> get copyWith =>
      __$$OnboardingOptionDtoImplCopyWithImpl<_$OnboardingOptionDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OnboardingOptionDtoImplToJson(
      this,
    );
  }
}

abstract class _OnboardingOptionDto implements OnboardingOptionDto {
  const factory _OnboardingOptionDto(
      {required final int optionId,
      required final String label,
      required final String valueCode}) = _$OnboardingOptionDtoImpl;

  factory _OnboardingOptionDto.fromJson(Map<String, dynamic> json) =
      _$OnboardingOptionDtoImpl.fromJson;

  @override
  int get optionId;
  @override
  String get label;
  @override
  String get valueCode;
  @override
  @JsonKey(ignore: true)
  _$$OnboardingOptionDtoImplCopyWith<_$OnboardingOptionDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OnboardingQuestionDto _$OnboardingQuestionDtoFromJson(
    Map<String, dynamic> json) {
  return _OnboardingQuestionDto.fromJson(json);
}

/// @nodoc
mixin _$OnboardingQuestionDto {
  int get questionId => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get answerType => throw _privateConstructorUsedError;
  int get maxSelect => throw _privateConstructorUsedError;
  List<OnboardingOptionDto> get options => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OnboardingQuestionDtoCopyWith<OnboardingQuestionDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OnboardingQuestionDtoCopyWith<$Res> {
  factory $OnboardingQuestionDtoCopyWith(OnboardingQuestionDto value,
          $Res Function(OnboardingQuestionDto) then) =
      _$OnboardingQuestionDtoCopyWithImpl<$Res, OnboardingQuestionDto>;
  @useResult
  $Res call(
      {int questionId,
      String code,
      String title,
      String answerType,
      int maxSelect,
      List<OnboardingOptionDto> options});
}

/// @nodoc
class _$OnboardingQuestionDtoCopyWithImpl<$Res,
        $Val extends OnboardingQuestionDto>
    implements $OnboardingQuestionDtoCopyWith<$Res> {
  _$OnboardingQuestionDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? questionId = null,
    Object? code = null,
    Object? title = null,
    Object? answerType = null,
    Object? maxSelect = null,
    Object? options = null,
  }) {
    return _then(_value.copyWith(
      questionId: null == questionId
          ? _value.questionId
          : questionId // ignore: cast_nullable_to_non_nullable
              as int,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      answerType: null == answerType
          ? _value.answerType
          : answerType // ignore: cast_nullable_to_non_nullable
              as String,
      maxSelect: null == maxSelect
          ? _value.maxSelect
          : maxSelect // ignore: cast_nullable_to_non_nullable
              as int,
      options: null == options
          ? _value.options
          : options // ignore: cast_nullable_to_non_nullable
              as List<OnboardingOptionDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OnboardingQuestionDtoImplCopyWith<$Res>
    implements $OnboardingQuestionDtoCopyWith<$Res> {
  factory _$$OnboardingQuestionDtoImplCopyWith(
          _$OnboardingQuestionDtoImpl value,
          $Res Function(_$OnboardingQuestionDtoImpl) then) =
      __$$OnboardingQuestionDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int questionId,
      String code,
      String title,
      String answerType,
      int maxSelect,
      List<OnboardingOptionDto> options});
}

/// @nodoc
class __$$OnboardingQuestionDtoImplCopyWithImpl<$Res>
    extends _$OnboardingQuestionDtoCopyWithImpl<$Res,
        _$OnboardingQuestionDtoImpl>
    implements _$$OnboardingQuestionDtoImplCopyWith<$Res> {
  __$$OnboardingQuestionDtoImplCopyWithImpl(_$OnboardingQuestionDtoImpl _value,
      $Res Function(_$OnboardingQuestionDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? questionId = null,
    Object? code = null,
    Object? title = null,
    Object? answerType = null,
    Object? maxSelect = null,
    Object? options = null,
  }) {
    return _then(_$OnboardingQuestionDtoImpl(
      questionId: null == questionId
          ? _value.questionId
          : questionId // ignore: cast_nullable_to_non_nullable
              as int,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      answerType: null == answerType
          ? _value.answerType
          : answerType // ignore: cast_nullable_to_non_nullable
              as String,
      maxSelect: null == maxSelect
          ? _value.maxSelect
          : maxSelect // ignore: cast_nullable_to_non_nullable
              as int,
      options: null == options
          ? _value._options
          : options // ignore: cast_nullable_to_non_nullable
              as List<OnboardingOptionDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OnboardingQuestionDtoImpl implements _OnboardingQuestionDto {
  const _$OnboardingQuestionDtoImpl(
      {required this.questionId,
      required this.code,
      required this.title,
      required this.answerType,
      required this.maxSelect,
      required final List<OnboardingOptionDto> options})
      : _options = options;

  factory _$OnboardingQuestionDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$OnboardingQuestionDtoImplFromJson(json);

  @override
  final int questionId;
  @override
  final String code;
  @override
  final String title;
  @override
  final String answerType;
  @override
  final int maxSelect;
  final List<OnboardingOptionDto> _options;
  @override
  List<OnboardingOptionDto> get options {
    if (_options is EqualUnmodifiableListView) return _options;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_options);
  }

  @override
  String toString() {
    return 'OnboardingQuestionDto(questionId: $questionId, code: $code, title: $title, answerType: $answerType, maxSelect: $maxSelect, options: $options)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnboardingQuestionDtoImpl &&
            (identical(other.questionId, questionId) ||
                other.questionId == questionId) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.answerType, answerType) ||
                other.answerType == answerType) &&
            (identical(other.maxSelect, maxSelect) ||
                other.maxSelect == maxSelect) &&
            const DeepCollectionEquality().equals(other._options, _options));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, questionId, code, title,
      answerType, maxSelect, const DeepCollectionEquality().hash(_options));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OnboardingQuestionDtoImplCopyWith<_$OnboardingQuestionDtoImpl>
      get copyWith => __$$OnboardingQuestionDtoImplCopyWithImpl<
          _$OnboardingQuestionDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OnboardingQuestionDtoImplToJson(
      this,
    );
  }
}

abstract class _OnboardingQuestionDto implements OnboardingQuestionDto {
  const factory _OnboardingQuestionDto(
          {required final int questionId,
          required final String code,
          required final String title,
          required final String answerType,
          required final int maxSelect,
          required final List<OnboardingOptionDto> options}) =
      _$OnboardingQuestionDtoImpl;

  factory _OnboardingQuestionDto.fromJson(Map<String, dynamic> json) =
      _$OnboardingQuestionDtoImpl.fromJson;

  @override
  int get questionId;
  @override
  String get code;
  @override
  String get title;
  @override
  String get answerType;
  @override
  int get maxSelect;
  @override
  List<OnboardingOptionDto> get options;
  @override
  @JsonKey(ignore: true)
  _$$OnboardingQuestionDtoImplCopyWith<_$OnboardingQuestionDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

OnboardingQuestionsResponseDto _$OnboardingQuestionsResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _OnboardingQuestionsResponseDto.fromJson(json);
}

/// @nodoc
mixin _$OnboardingQuestionsResponseDto {
  List<OnboardingQuestionDto> get questions =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OnboardingQuestionsResponseDtoCopyWith<OnboardingQuestionsResponseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OnboardingQuestionsResponseDtoCopyWith<$Res> {
  factory $OnboardingQuestionsResponseDtoCopyWith(
          OnboardingQuestionsResponseDto value,
          $Res Function(OnboardingQuestionsResponseDto) then) =
      _$OnboardingQuestionsResponseDtoCopyWithImpl<$Res,
          OnboardingQuestionsResponseDto>;
  @useResult
  $Res call({List<OnboardingQuestionDto> questions});
}

/// @nodoc
class _$OnboardingQuestionsResponseDtoCopyWithImpl<$Res,
        $Val extends OnboardingQuestionsResponseDto>
    implements $OnboardingQuestionsResponseDtoCopyWith<$Res> {
  _$OnboardingQuestionsResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? questions = null,
  }) {
    return _then(_value.copyWith(
      questions: null == questions
          ? _value.questions
          : questions // ignore: cast_nullable_to_non_nullable
              as List<OnboardingQuestionDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OnboardingQuestionsResponseDtoImplCopyWith<$Res>
    implements $OnboardingQuestionsResponseDtoCopyWith<$Res> {
  factory _$$OnboardingQuestionsResponseDtoImplCopyWith(
          _$OnboardingQuestionsResponseDtoImpl value,
          $Res Function(_$OnboardingQuestionsResponseDtoImpl) then) =
      __$$OnboardingQuestionsResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<OnboardingQuestionDto> questions});
}

/// @nodoc
class __$$OnboardingQuestionsResponseDtoImplCopyWithImpl<$Res>
    extends _$OnboardingQuestionsResponseDtoCopyWithImpl<$Res,
        _$OnboardingQuestionsResponseDtoImpl>
    implements _$$OnboardingQuestionsResponseDtoImplCopyWith<$Res> {
  __$$OnboardingQuestionsResponseDtoImplCopyWithImpl(
      _$OnboardingQuestionsResponseDtoImpl _value,
      $Res Function(_$OnboardingQuestionsResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? questions = null,
  }) {
    return _then(_$OnboardingQuestionsResponseDtoImpl(
      questions: null == questions
          ? _value._questions
          : questions // ignore: cast_nullable_to_non_nullable
              as List<OnboardingQuestionDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OnboardingQuestionsResponseDtoImpl
    implements _OnboardingQuestionsResponseDto {
  const _$OnboardingQuestionsResponseDtoImpl(
      {required final List<OnboardingQuestionDto> questions})
      : _questions = questions;

  factory _$OnboardingQuestionsResponseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$OnboardingQuestionsResponseDtoImplFromJson(json);

  final List<OnboardingQuestionDto> _questions;
  @override
  List<OnboardingQuestionDto> get questions {
    if (_questions is EqualUnmodifiableListView) return _questions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_questions);
  }

  @override
  String toString() {
    return 'OnboardingQuestionsResponseDto(questions: $questions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnboardingQuestionsResponseDtoImpl &&
            const DeepCollectionEquality()
                .equals(other._questions, _questions));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_questions));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OnboardingQuestionsResponseDtoImplCopyWith<
          _$OnboardingQuestionsResponseDtoImpl>
      get copyWith => __$$OnboardingQuestionsResponseDtoImplCopyWithImpl<
          _$OnboardingQuestionsResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OnboardingQuestionsResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _OnboardingQuestionsResponseDto
    implements OnboardingQuestionsResponseDto {
  const factory _OnboardingQuestionsResponseDto(
          {required final List<OnboardingQuestionDto> questions}) =
      _$OnboardingQuestionsResponseDtoImpl;

  factory _OnboardingQuestionsResponseDto.fromJson(Map<String, dynamic> json) =
      _$OnboardingQuestionsResponseDtoImpl.fromJson;

  @override
  List<OnboardingQuestionDto> get questions;
  @override
  @JsonKey(ignore: true)
  _$$OnboardingQuestionsResponseDtoImplCopyWith<
          _$OnboardingQuestionsResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

OnboardingAnswerSubmitDto _$OnboardingAnswerSubmitDtoFromJson(
    Map<String, dynamic> json) {
  return _OnboardingAnswerSubmitDto.fromJson(json);
}

/// @nodoc
mixin _$OnboardingAnswerSubmitDto {
  int get questionId => throw _privateConstructorUsedError;
  List<int> get optionIds => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OnboardingAnswerSubmitDtoCopyWith<OnboardingAnswerSubmitDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OnboardingAnswerSubmitDtoCopyWith<$Res> {
  factory $OnboardingAnswerSubmitDtoCopyWith(OnboardingAnswerSubmitDto value,
          $Res Function(OnboardingAnswerSubmitDto) then) =
      _$OnboardingAnswerSubmitDtoCopyWithImpl<$Res, OnboardingAnswerSubmitDto>;
  @useResult
  $Res call({int questionId, List<int> optionIds});
}

/// @nodoc
class _$OnboardingAnswerSubmitDtoCopyWithImpl<$Res,
        $Val extends OnboardingAnswerSubmitDto>
    implements $OnboardingAnswerSubmitDtoCopyWith<$Res> {
  _$OnboardingAnswerSubmitDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? questionId = null,
    Object? optionIds = null,
  }) {
    return _then(_value.copyWith(
      questionId: null == questionId
          ? _value.questionId
          : questionId // ignore: cast_nullable_to_non_nullable
              as int,
      optionIds: null == optionIds
          ? _value.optionIds
          : optionIds // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OnboardingAnswerSubmitDtoImplCopyWith<$Res>
    implements $OnboardingAnswerSubmitDtoCopyWith<$Res> {
  factory _$$OnboardingAnswerSubmitDtoImplCopyWith(
          _$OnboardingAnswerSubmitDtoImpl value,
          $Res Function(_$OnboardingAnswerSubmitDtoImpl) then) =
      __$$OnboardingAnswerSubmitDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int questionId, List<int> optionIds});
}

/// @nodoc
class __$$OnboardingAnswerSubmitDtoImplCopyWithImpl<$Res>
    extends _$OnboardingAnswerSubmitDtoCopyWithImpl<$Res,
        _$OnboardingAnswerSubmitDtoImpl>
    implements _$$OnboardingAnswerSubmitDtoImplCopyWith<$Res> {
  __$$OnboardingAnswerSubmitDtoImplCopyWithImpl(
      _$OnboardingAnswerSubmitDtoImpl _value,
      $Res Function(_$OnboardingAnswerSubmitDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? questionId = null,
    Object? optionIds = null,
  }) {
    return _then(_$OnboardingAnswerSubmitDtoImpl(
      questionId: null == questionId
          ? _value.questionId
          : questionId // ignore: cast_nullable_to_non_nullable
              as int,
      optionIds: null == optionIds
          ? _value._optionIds
          : optionIds // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OnboardingAnswerSubmitDtoImpl implements _OnboardingAnswerSubmitDto {
  const _$OnboardingAnswerSubmitDtoImpl(
      {required this.questionId, required final List<int> optionIds})
      : _optionIds = optionIds;

  factory _$OnboardingAnswerSubmitDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$OnboardingAnswerSubmitDtoImplFromJson(json);

  @override
  final int questionId;
  final List<int> _optionIds;
  @override
  List<int> get optionIds {
    if (_optionIds is EqualUnmodifiableListView) return _optionIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_optionIds);
  }

  @override
  String toString() {
    return 'OnboardingAnswerSubmitDto(questionId: $questionId, optionIds: $optionIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnboardingAnswerSubmitDtoImpl &&
            (identical(other.questionId, questionId) ||
                other.questionId == questionId) &&
            const DeepCollectionEquality()
                .equals(other._optionIds, _optionIds));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, questionId, const DeepCollectionEquality().hash(_optionIds));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OnboardingAnswerSubmitDtoImplCopyWith<_$OnboardingAnswerSubmitDtoImpl>
      get copyWith => __$$OnboardingAnswerSubmitDtoImplCopyWithImpl<
          _$OnboardingAnswerSubmitDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OnboardingAnswerSubmitDtoImplToJson(
      this,
    );
  }
}

abstract class _OnboardingAnswerSubmitDto implements OnboardingAnswerSubmitDto {
  const factory _OnboardingAnswerSubmitDto(
      {required final int questionId,
      required final List<int> optionIds}) = _$OnboardingAnswerSubmitDtoImpl;

  factory _OnboardingAnswerSubmitDto.fromJson(Map<String, dynamic> json) =
      _$OnboardingAnswerSubmitDtoImpl.fromJson;

  @override
  int get questionId;
  @override
  List<int> get optionIds;
  @override
  @JsonKey(ignore: true)
  _$$OnboardingAnswerSubmitDtoImplCopyWith<_$OnboardingAnswerSubmitDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

TokenDto _$TokenDtoFromJson(Map<String, dynamic> json) {
  return _TokenDto.fromJson(json);
}

/// @nodoc
mixin _$TokenDto {
  String get accessToken => throw _privateConstructorUsedError;
  String get refreshToken => throw _privateConstructorUsedError;
  int get userId => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TokenDtoCopyWith<TokenDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TokenDtoCopyWith<$Res> {
  factory $TokenDtoCopyWith(TokenDto value, $Res Function(TokenDto) then) =
      _$TokenDtoCopyWithImpl<$Res, TokenDto>;
  @useResult
  $Res call({String accessToken, String refreshToken, int userId, String role});
}

/// @nodoc
class _$TokenDtoCopyWithImpl<$Res, $Val extends TokenDto>
    implements $TokenDtoCopyWith<$Res> {
  _$TokenDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = null,
    Object? refreshToken = null,
    Object? userId = null,
    Object? role = null,
  }) {
    return _then(_value.copyWith(
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      refreshToken: null == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TokenDtoImplCopyWith<$Res>
    implements $TokenDtoCopyWith<$Res> {
  factory _$$TokenDtoImplCopyWith(
          _$TokenDtoImpl value, $Res Function(_$TokenDtoImpl) then) =
      __$$TokenDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String accessToken, String refreshToken, int userId, String role});
}

/// @nodoc
class __$$TokenDtoImplCopyWithImpl<$Res>
    extends _$TokenDtoCopyWithImpl<$Res, _$TokenDtoImpl>
    implements _$$TokenDtoImplCopyWith<$Res> {
  __$$TokenDtoImplCopyWithImpl(
      _$TokenDtoImpl _value, $Res Function(_$TokenDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = null,
    Object? refreshToken = null,
    Object? userId = null,
    Object? role = null,
  }) {
    return _then(_$TokenDtoImpl(
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      refreshToken: null == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TokenDtoImpl implements _TokenDto {
  const _$TokenDtoImpl(
      {required this.accessToken,
      required this.refreshToken,
      required this.userId,
      required this.role});

  factory _$TokenDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$TokenDtoImplFromJson(json);

  @override
  final String accessToken;
  @override
  final String refreshToken;
  @override
  final int userId;
  @override
  final String role;

  @override
  String toString() {
    return 'TokenDto(accessToken: $accessToken, refreshToken: $refreshToken, userId: $userId, role: $role)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TokenDtoImpl &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.role, role) || other.role == role));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, accessToken, refreshToken, userId, role);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TokenDtoImplCopyWith<_$TokenDtoImpl> get copyWith =>
      __$$TokenDtoImplCopyWithImpl<_$TokenDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TokenDtoImplToJson(
      this,
    );
  }
}

abstract class _TokenDto implements TokenDto {
  const factory _TokenDto(
      {required final String accessToken,
      required final String refreshToken,
      required final int userId,
      required final String role}) = _$TokenDtoImpl;

  factory _TokenDto.fromJson(Map<String, dynamic> json) =
      _$TokenDtoImpl.fromJson;

  @override
  String get accessToken;
  @override
  String get refreshToken;
  @override
  int get userId;
  @override
  String get role;
  @override
  @JsonKey(ignore: true)
  _$$TokenDtoImplCopyWith<_$TokenDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OnboardingSubmitResponseDto _$OnboardingSubmitResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _OnboardingSubmitResponseDto.fromJson(json);
}

/// @nodoc
mixin _$OnboardingSubmitResponseDto {
  bool get companionSurveyCompleted => throw _privateConstructorUsedError;
  TokenDto? get token => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OnboardingSubmitResponseDtoCopyWith<OnboardingSubmitResponseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OnboardingSubmitResponseDtoCopyWith<$Res> {
  factory $OnboardingSubmitResponseDtoCopyWith(
          OnboardingSubmitResponseDto value,
          $Res Function(OnboardingSubmitResponseDto) then) =
      _$OnboardingSubmitResponseDtoCopyWithImpl<$Res,
          OnboardingSubmitResponseDto>;
  @useResult
  $Res call({bool companionSurveyCompleted, TokenDto? token});

  $TokenDtoCopyWith<$Res>? get token;
}

/// @nodoc
class _$OnboardingSubmitResponseDtoCopyWithImpl<$Res,
        $Val extends OnboardingSubmitResponseDto>
    implements $OnboardingSubmitResponseDtoCopyWith<$Res> {
  _$OnboardingSubmitResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? companionSurveyCompleted = null,
    Object? token = freezed,
  }) {
    return _then(_value.copyWith(
      companionSurveyCompleted: null == companionSurveyCompleted
          ? _value.companionSurveyCompleted
          : companionSurveyCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as TokenDto?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $TokenDtoCopyWith<$Res>? get token {
    if (_value.token == null) {
      return null;
    }

    return $TokenDtoCopyWith<$Res>(_value.token!, (value) {
      return _then(_value.copyWith(token: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OnboardingSubmitResponseDtoImplCopyWith<$Res>
    implements $OnboardingSubmitResponseDtoCopyWith<$Res> {
  factory _$$OnboardingSubmitResponseDtoImplCopyWith(
          _$OnboardingSubmitResponseDtoImpl value,
          $Res Function(_$OnboardingSubmitResponseDtoImpl) then) =
      __$$OnboardingSubmitResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool companionSurveyCompleted, TokenDto? token});

  @override
  $TokenDtoCopyWith<$Res>? get token;
}

/// @nodoc
class __$$OnboardingSubmitResponseDtoImplCopyWithImpl<$Res>
    extends _$OnboardingSubmitResponseDtoCopyWithImpl<$Res,
        _$OnboardingSubmitResponseDtoImpl>
    implements _$$OnboardingSubmitResponseDtoImplCopyWith<$Res> {
  __$$OnboardingSubmitResponseDtoImplCopyWithImpl(
      _$OnboardingSubmitResponseDtoImpl _value,
      $Res Function(_$OnboardingSubmitResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? companionSurveyCompleted = null,
    Object? token = freezed,
  }) {
    return _then(_$OnboardingSubmitResponseDtoImpl(
      companionSurveyCompleted: null == companionSurveyCompleted
          ? _value.companionSurveyCompleted
          : companionSurveyCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as TokenDto?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OnboardingSubmitResponseDtoImpl
    implements _OnboardingSubmitResponseDto {
  const _$OnboardingSubmitResponseDtoImpl(
      {required this.companionSurveyCompleted, this.token});

  factory _$OnboardingSubmitResponseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$OnboardingSubmitResponseDtoImplFromJson(json);

  @override
  final bool companionSurveyCompleted;
  @override
  final TokenDto? token;

  @override
  String toString() {
    return 'OnboardingSubmitResponseDto(companionSurveyCompleted: $companionSurveyCompleted, token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnboardingSubmitResponseDtoImpl &&
            (identical(
                    other.companionSurveyCompleted, companionSurveyCompleted) ||
                other.companionSurveyCompleted == companionSurveyCompleted) &&
            (identical(other.token, token) || other.token == token));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, companionSurveyCompleted, token);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OnboardingSubmitResponseDtoImplCopyWith<_$OnboardingSubmitResponseDtoImpl>
      get copyWith => __$$OnboardingSubmitResponseDtoImplCopyWithImpl<
          _$OnboardingSubmitResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OnboardingSubmitResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _OnboardingSubmitResponseDto
    implements OnboardingSubmitResponseDto {
  const factory _OnboardingSubmitResponseDto(
      {required final bool companionSurveyCompleted,
      final TokenDto? token}) = _$OnboardingSubmitResponseDtoImpl;

  factory _OnboardingSubmitResponseDto.fromJson(Map<String, dynamic> json) =
      _$OnboardingSubmitResponseDtoImpl.fromJson;

  @override
  bool get companionSurveyCompleted;
  @override
  TokenDto? get token;
  @override
  @JsonKey(ignore: true)
  _$$OnboardingSubmitResponseDtoImplCopyWith<_$OnboardingSubmitResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

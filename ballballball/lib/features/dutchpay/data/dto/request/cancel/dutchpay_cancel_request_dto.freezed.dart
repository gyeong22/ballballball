// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dutchpay_cancel_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DutchpayCancelRequestDto _$DutchpayCancelRequestDtoFromJson(
    Map<String, dynamic> json) {
  return _DutchpayCancelRequestDto.fromJson(json);
}

/// @nodoc
mixin _$DutchpayCancelRequestDto {
  String get cancelReason => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DutchpayCancelRequestDtoCopyWith<DutchpayCancelRequestDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DutchpayCancelRequestDtoCopyWith<$Res> {
  factory $DutchpayCancelRequestDtoCopyWith(DutchpayCancelRequestDto value,
          $Res Function(DutchpayCancelRequestDto) then) =
      _$DutchpayCancelRequestDtoCopyWithImpl<$Res, DutchpayCancelRequestDto>;
  @useResult
  $Res call({String cancelReason});
}

/// @nodoc
class _$DutchpayCancelRequestDtoCopyWithImpl<$Res,
        $Val extends DutchpayCancelRequestDto>
    implements $DutchpayCancelRequestDtoCopyWith<$Res> {
  _$DutchpayCancelRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cancelReason = null,
  }) {
    return _then(_value.copyWith(
      cancelReason: null == cancelReason
          ? _value.cancelReason
          : cancelReason // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DutchpayCancelRequestDtoImplCopyWith<$Res>
    implements $DutchpayCancelRequestDtoCopyWith<$Res> {
  factory _$$DutchpayCancelRequestDtoImplCopyWith(
          _$DutchpayCancelRequestDtoImpl value,
          $Res Function(_$DutchpayCancelRequestDtoImpl) then) =
      __$$DutchpayCancelRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String cancelReason});
}

/// @nodoc
class __$$DutchpayCancelRequestDtoImplCopyWithImpl<$Res>
    extends _$DutchpayCancelRequestDtoCopyWithImpl<$Res,
        _$DutchpayCancelRequestDtoImpl>
    implements _$$DutchpayCancelRequestDtoImplCopyWith<$Res> {
  __$$DutchpayCancelRequestDtoImplCopyWithImpl(
      _$DutchpayCancelRequestDtoImpl _value,
      $Res Function(_$DutchpayCancelRequestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cancelReason = null,
  }) {
    return _then(_$DutchpayCancelRequestDtoImpl(
      cancelReason: null == cancelReason
          ? _value.cancelReason
          : cancelReason // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DutchpayCancelRequestDtoImpl implements _DutchpayCancelRequestDto {
  const _$DutchpayCancelRequestDtoImpl({required this.cancelReason});

  factory _$DutchpayCancelRequestDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$DutchpayCancelRequestDtoImplFromJson(json);

  @override
  final String cancelReason;

  @override
  String toString() {
    return 'DutchpayCancelRequestDto(cancelReason: $cancelReason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DutchpayCancelRequestDtoImpl &&
            (identical(other.cancelReason, cancelReason) ||
                other.cancelReason == cancelReason));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, cancelReason);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DutchpayCancelRequestDtoImplCopyWith<_$DutchpayCancelRequestDtoImpl>
      get copyWith => __$$DutchpayCancelRequestDtoImplCopyWithImpl<
          _$DutchpayCancelRequestDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DutchpayCancelRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _DutchpayCancelRequestDto implements DutchpayCancelRequestDto {
  const factory _DutchpayCancelRequestDto(
      {required final String cancelReason}) = _$DutchpayCancelRequestDtoImpl;

  factory _DutchpayCancelRequestDto.fromJson(Map<String, dynamic> json) =
      _$DutchpayCancelRequestDtoImpl.fromJson;

  @override
  String get cancelReason;
  @override
  @JsonKey(ignore: true)
  _$$DutchpayCancelRequestDtoImplCopyWith<_$DutchpayCancelRequestDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

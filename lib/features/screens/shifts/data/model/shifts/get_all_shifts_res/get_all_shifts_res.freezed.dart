// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_all_shifts_res.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetAllShiftsRes _$GetAllShiftsResFromJson(Map<String, dynamic> json) {
  return _GetAllShiftsRes.fromJson(json);
}

/// @nodoc
mixin _$GetAllShiftsRes {
  List<Shift> get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GetAllShiftsResCopyWith<GetAllShiftsRes> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetAllShiftsResCopyWith<$Res> {
  factory $GetAllShiftsResCopyWith(
          GetAllShiftsRes value, $Res Function(GetAllShiftsRes) then) =
      _$GetAllShiftsResCopyWithImpl<$Res, GetAllShiftsRes>;
  @useResult
  $Res call({List<Shift> data});
}

/// @nodoc
class _$GetAllShiftsResCopyWithImpl<$Res, $Val extends GetAllShiftsRes>
    implements $GetAllShiftsResCopyWith<$Res> {
  _$GetAllShiftsResCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<Shift>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetAllShiftsResImplCopyWith<$Res>
    implements $GetAllShiftsResCopyWith<$Res> {
  factory _$$GetAllShiftsResImplCopyWith(_$GetAllShiftsResImpl value,
          $Res Function(_$GetAllShiftsResImpl) then) =
      __$$GetAllShiftsResImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Shift> data});
}

/// @nodoc
class __$$GetAllShiftsResImplCopyWithImpl<$Res>
    extends _$GetAllShiftsResCopyWithImpl<$Res, _$GetAllShiftsResImpl>
    implements _$$GetAllShiftsResImplCopyWith<$Res> {
  __$$GetAllShiftsResImplCopyWithImpl(
      _$GetAllShiftsResImpl _value, $Res Function(_$GetAllShiftsResImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_$GetAllShiftsResImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<Shift>,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$GetAllShiftsResImpl extends _GetAllShiftsRes {
  const _$GetAllShiftsResImpl({required final List<Shift> data})
      : _data = data,
        super._();

  factory _$GetAllShiftsResImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetAllShiftsResImplFromJson(json);

  final List<Shift> _data;
  @override
  List<Shift> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GetAllShiftsResImplCopyWith<_$GetAllShiftsResImpl> get copyWith =>
      __$$GetAllShiftsResImplCopyWithImpl<_$GetAllShiftsResImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetAllShiftsResImplToJson(
      this,
    );
  }
}

abstract class _GetAllShiftsRes extends GetAllShiftsRes {
  const factory _GetAllShiftsRes({required final List<Shift> data}) =
      _$GetAllShiftsResImpl;
  const _GetAllShiftsRes._() : super._();

  factory _GetAllShiftsRes.fromJson(Map<String, dynamic> json) =
      _$GetAllShiftsResImpl.fromJson;

  @override
  List<Shift> get data;
  @override
  @JsonKey(ignore: true)
  _$$GetAllShiftsResImplCopyWith<_$GetAllShiftsResImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

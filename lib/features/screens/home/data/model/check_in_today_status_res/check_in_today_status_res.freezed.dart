// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'check_in_today_status_res.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CheckInTodayStatusRes _$CheckInTodayStatusResFromJson(
    Map<String, dynamic> json) {
  return _CheckInTodayStatusRes.fromJson(json);
}

/// @nodoc
mixin _$CheckInTodayStatusRes {
  String get date => throw _privateConstructorUsedError;
  bool get has_checked_in => throw _privateConstructorUsedError;
  bool get is_open => throw _privateConstructorUsedError;
  Activeattendance? get active_attendance => throw _privateConstructorUsedError;
  Shift? get shift => throw _privateConstructorUsedError;
  Branch? get branch => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CheckInTodayStatusResCopyWith<CheckInTodayStatusRes> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckInTodayStatusResCopyWith<$Res> {
  factory $CheckInTodayStatusResCopyWith(CheckInTodayStatusRes value,
          $Res Function(CheckInTodayStatusRes) then) =
      _$CheckInTodayStatusResCopyWithImpl<$Res, CheckInTodayStatusRes>;
  @useResult
  $Res call(
      {String date,
      bool has_checked_in,
      bool is_open,
      Activeattendance? active_attendance,
      Shift? shift,
      Branch? branch});

  $ActiveattendanceCopyWith<$Res>? get active_attendance;
  $ShiftCopyWith<$Res>? get shift;
  $BranchCopyWith<$Res>? get branch;
}

/// @nodoc
class _$CheckInTodayStatusResCopyWithImpl<$Res,
        $Val extends CheckInTodayStatusRes>
    implements $CheckInTodayStatusResCopyWith<$Res> {
  _$CheckInTodayStatusResCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? has_checked_in = null,
    Object? is_open = null,
    Object? active_attendance = freezed,
    Object? shift = freezed,
    Object? branch = freezed,
  }) {
    return _then(_value.copyWith(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      has_checked_in: null == has_checked_in
          ? _value.has_checked_in
          : has_checked_in // ignore: cast_nullable_to_non_nullable
              as bool,
      is_open: null == is_open
          ? _value.is_open
          : is_open // ignore: cast_nullable_to_non_nullable
              as bool,
      active_attendance: freezed == active_attendance
          ? _value.active_attendance
          : active_attendance // ignore: cast_nullable_to_non_nullable
              as Activeattendance?,
      shift: freezed == shift
          ? _value.shift
          : shift // ignore: cast_nullable_to_non_nullable
              as Shift?,
      branch: freezed == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as Branch?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ActiveattendanceCopyWith<$Res>? get active_attendance {
    if (_value.active_attendance == null) {
      return null;
    }

    return $ActiveattendanceCopyWith<$Res>(_value.active_attendance!, (value) {
      return _then(_value.copyWith(active_attendance: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $ShiftCopyWith<$Res>? get shift {
    if (_value.shift == null) {
      return null;
    }

    return $ShiftCopyWith<$Res>(_value.shift!, (value) {
      return _then(_value.copyWith(shift: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $BranchCopyWith<$Res>? get branch {
    if (_value.branch == null) {
      return null;
    }

    return $BranchCopyWith<$Res>(_value.branch!, (value) {
      return _then(_value.copyWith(branch: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CheckInTodayStatusResImplCopyWith<$Res>
    implements $CheckInTodayStatusResCopyWith<$Res> {
  factory _$$CheckInTodayStatusResImplCopyWith(
          _$CheckInTodayStatusResImpl value,
          $Res Function(_$CheckInTodayStatusResImpl) then) =
      __$$CheckInTodayStatusResImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String date,
      bool has_checked_in,
      bool is_open,
      Activeattendance? active_attendance,
      Shift? shift,
      Branch? branch});

  @override
  $ActiveattendanceCopyWith<$Res>? get active_attendance;
  @override
  $ShiftCopyWith<$Res>? get shift;
  @override
  $BranchCopyWith<$Res>? get branch;
}

/// @nodoc
class __$$CheckInTodayStatusResImplCopyWithImpl<$Res>
    extends _$CheckInTodayStatusResCopyWithImpl<$Res,
        _$CheckInTodayStatusResImpl>
    implements _$$CheckInTodayStatusResImplCopyWith<$Res> {
  __$$CheckInTodayStatusResImplCopyWithImpl(_$CheckInTodayStatusResImpl _value,
      $Res Function(_$CheckInTodayStatusResImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? has_checked_in = null,
    Object? is_open = null,
    Object? active_attendance = freezed,
    Object? shift = freezed,
    Object? branch = freezed,
  }) {
    return _then(_$CheckInTodayStatusResImpl(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      has_checked_in: null == has_checked_in
          ? _value.has_checked_in
          : has_checked_in // ignore: cast_nullable_to_non_nullable
              as bool,
      is_open: null == is_open
          ? _value.is_open
          : is_open // ignore: cast_nullable_to_non_nullable
              as bool,
      active_attendance: freezed == active_attendance
          ? _value.active_attendance
          : active_attendance // ignore: cast_nullable_to_non_nullable
              as Activeattendance?,
      shift: freezed == shift
          ? _value.shift
          : shift // ignore: cast_nullable_to_non_nullable
              as Shift?,
      branch: freezed == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as Branch?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$CheckInTodayStatusResImpl extends _CheckInTodayStatusRes {
  const _$CheckInTodayStatusResImpl(
      {required this.date,
      required this.has_checked_in,
      required this.is_open,
      required this.active_attendance,
      required this.shift,
      required this.branch})
      : super._();

  factory _$CheckInTodayStatusResImpl.fromJson(Map<String, dynamic> json) =>
      _$$CheckInTodayStatusResImplFromJson(json);

  @override
  final String date;
  @override
  final bool has_checked_in;
  @override
  final bool is_open;
  @override
  final Activeattendance? active_attendance;
  @override
  final Shift? shift;
  @override
  final Branch? branch;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckInTodayStatusResImplCopyWith<_$CheckInTodayStatusResImpl>
      get copyWith => __$$CheckInTodayStatusResImplCopyWithImpl<
          _$CheckInTodayStatusResImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CheckInTodayStatusResImplToJson(
      this,
    );
  }
}

abstract class _CheckInTodayStatusRes extends CheckInTodayStatusRes {
  const factory _CheckInTodayStatusRes(
      {required final String date,
      required final bool has_checked_in,
      required final bool is_open,
      required final Activeattendance? active_attendance,
      required final Shift? shift,
      required final Branch? branch}) = _$CheckInTodayStatusResImpl;
  const _CheckInTodayStatusRes._() : super._();

  factory _CheckInTodayStatusRes.fromJson(Map<String, dynamic> json) =
      _$CheckInTodayStatusResImpl.fromJson;

  @override
  String get date;
  @override
  bool get has_checked_in;
  @override
  bool get is_open;
  @override
  Activeattendance? get active_attendance;
  @override
  Shift? get shift;
  @override
  Branch? get branch;
  @override
  @JsonKey(ignore: true)
  _$$CheckInTodayStatusResImplCopyWith<_$CheckInTodayStatusResImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Activeattendance _$ActiveattendanceFromJson(Map<String, dynamic> json) {
  return _Activeattendance.fromJson(json);
}

/// @nodoc
mixin _$Activeattendance {
  int get id => throw _privateConstructorUsedError;
  String? get check_in_at => throw _privateConstructorUsedError;
  String? get check_out_at => throw _privateConstructorUsedError;
  Checkinmethod? get check_in_method => throw _privateConstructorUsedError;
  Checkoutmethod? get check_out_method => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ActiveattendanceCopyWith<Activeattendance> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActiveattendanceCopyWith<$Res> {
  factory $ActiveattendanceCopyWith(
          Activeattendance value, $Res Function(Activeattendance) then) =
      _$ActiveattendanceCopyWithImpl<$Res, Activeattendance>;
  @useResult
  $Res call(
      {int id,
      String? check_in_at,
      String? check_out_at,
      Checkinmethod? check_in_method,
      Checkoutmethod? check_out_method});

  $CheckinmethodCopyWith<$Res>? get check_in_method;
  $CheckoutmethodCopyWith<$Res>? get check_out_method;
}

/// @nodoc
class _$ActiveattendanceCopyWithImpl<$Res, $Val extends Activeattendance>
    implements $ActiveattendanceCopyWith<$Res> {
  _$ActiveattendanceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? check_in_at = freezed,
    Object? check_out_at = freezed,
    Object? check_in_method = freezed,
    Object? check_out_method = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      check_in_at: freezed == check_in_at
          ? _value.check_in_at
          : check_in_at // ignore: cast_nullable_to_non_nullable
              as String?,
      check_out_at: freezed == check_out_at
          ? _value.check_out_at
          : check_out_at // ignore: cast_nullable_to_non_nullable
              as String?,
      check_in_method: freezed == check_in_method
          ? _value.check_in_method
          : check_in_method // ignore: cast_nullable_to_non_nullable
              as Checkinmethod?,
      check_out_method: freezed == check_out_method
          ? _value.check_out_method
          : check_out_method // ignore: cast_nullable_to_non_nullable
              as Checkoutmethod?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CheckinmethodCopyWith<$Res>? get check_in_method {
    if (_value.check_in_method == null) {
      return null;
    }

    return $CheckinmethodCopyWith<$Res>(_value.check_in_method!, (value) {
      return _then(_value.copyWith(check_in_method: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $CheckoutmethodCopyWith<$Res>? get check_out_method {
    if (_value.check_out_method == null) {
      return null;
    }

    return $CheckoutmethodCopyWith<$Res>(_value.check_out_method!, (value) {
      return _then(_value.copyWith(check_out_method: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ActiveattendanceImplCopyWith<$Res>
    implements $ActiveattendanceCopyWith<$Res> {
  factory _$$ActiveattendanceImplCopyWith(_$ActiveattendanceImpl value,
          $Res Function(_$ActiveattendanceImpl) then) =
      __$$ActiveattendanceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String? check_in_at,
      String? check_out_at,
      Checkinmethod? check_in_method,
      Checkoutmethod? check_out_method});

  @override
  $CheckinmethodCopyWith<$Res>? get check_in_method;
  @override
  $CheckoutmethodCopyWith<$Res>? get check_out_method;
}

/// @nodoc
class __$$ActiveattendanceImplCopyWithImpl<$Res>
    extends _$ActiveattendanceCopyWithImpl<$Res, _$ActiveattendanceImpl>
    implements _$$ActiveattendanceImplCopyWith<$Res> {
  __$$ActiveattendanceImplCopyWithImpl(_$ActiveattendanceImpl _value,
      $Res Function(_$ActiveattendanceImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? check_in_at = freezed,
    Object? check_out_at = freezed,
    Object? check_in_method = freezed,
    Object? check_out_method = freezed,
  }) {
    return _then(_$ActiveattendanceImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      check_in_at: freezed == check_in_at
          ? _value.check_in_at
          : check_in_at // ignore: cast_nullable_to_non_nullable
              as String?,
      check_out_at: freezed == check_out_at
          ? _value.check_out_at
          : check_out_at // ignore: cast_nullable_to_non_nullable
              as String?,
      check_in_method: freezed == check_in_method
          ? _value.check_in_method
          : check_in_method // ignore: cast_nullable_to_non_nullable
              as Checkinmethod?,
      check_out_method: freezed == check_out_method
          ? _value.check_out_method
          : check_out_method // ignore: cast_nullable_to_non_nullable
              as Checkoutmethod?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ActiveattendanceImpl extends _Activeattendance {
  const _$ActiveattendanceImpl(
      {required this.id,
      required this.check_in_at,
      required this.check_out_at,
      required this.check_in_method,
      required this.check_out_method})
      : super._();

  factory _$ActiveattendanceImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActiveattendanceImplFromJson(json);

  @override
  final int id;
  @override
  final String? check_in_at;
  @override
  final String? check_out_at;
  @override
  final Checkinmethod? check_in_method;
  @override
  final Checkoutmethod? check_out_method;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ActiveattendanceImplCopyWith<_$ActiveattendanceImpl> get copyWith =>
      __$$ActiveattendanceImplCopyWithImpl<_$ActiveattendanceImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ActiveattendanceImplToJson(
      this,
    );
  }
}

abstract class _Activeattendance extends Activeattendance {
  const factory _Activeattendance(
          {required final int id,
          required final String? check_in_at,
          required final String? check_out_at,
          required final Checkinmethod? check_in_method,
          required final Checkoutmethod? check_out_method}) =
      _$ActiveattendanceImpl;
  const _Activeattendance._() : super._();

  factory _Activeattendance.fromJson(Map<String, dynamic> json) =
      _$ActiveattendanceImpl.fromJson;

  @override
  int get id;
  @override
  String? get check_in_at;
  @override
  String? get check_out_at;
  @override
  Checkinmethod? get check_in_method;
  @override
  Checkoutmethod? get check_out_method;
  @override
  @JsonKey(ignore: true)
  _$$ActiveattendanceImplCopyWith<_$ActiveattendanceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

User _$UserFromJson(Map<String, dynamic> json) {
  return _User.fromJson(json);
}

/// @nodoc
mixin _$User {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get employee_code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserCopyWith<User> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) then) =
      _$UserCopyWithImpl<$Res, User>;
  @useResult
  $Res call({int id, String name, String employee_code});
}

/// @nodoc
class _$UserCopyWithImpl<$Res, $Val extends User>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? employee_code = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      employee_code: null == employee_code
          ? _value.employee_code
          : employee_code // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserImplCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$$UserImplCopyWith(
          _$UserImpl value, $Res Function(_$UserImpl) then) =
      __$$UserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, String employee_code});
}

/// @nodoc
class __$$UserImplCopyWithImpl<$Res>
    extends _$UserCopyWithImpl<$Res, _$UserImpl>
    implements _$$UserImplCopyWith<$Res> {
  __$$UserImplCopyWithImpl(_$UserImpl _value, $Res Function(_$UserImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? employee_code = null,
  }) {
    return _then(_$UserImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      employee_code: null == employee_code
          ? _value.employee_code
          : employee_code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$UserImpl extends _User {
  const _$UserImpl(
      {required this.id, required this.name, required this.employee_code})
      : super._();

  factory _$UserImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String employee_code;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      __$$UserImplCopyWithImpl<_$UserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserImplToJson(
      this,
    );
  }
}

abstract class _User extends User {
  const factory _User(
      {required final int id,
      required final String name,
      required final String employee_code}) = _$UserImpl;
  const _User._() : super._();

  factory _User.fromJson(Map<String, dynamic> json) = _$UserImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get employee_code;
  @override
  @JsonKey(ignore: true)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Branch _$BranchFromJson(Map<String, dynamic> json) {
  return _Branch.fromJson(json);
}

/// @nodoc
mixin _$Branch {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BranchCopyWith<Branch> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BranchCopyWith<$Res> {
  factory $BranchCopyWith(Branch value, $Res Function(Branch) then) =
      _$BranchCopyWithImpl<$Res, Branch>;
  @useResult
  $Res call({int id, String name, String code});
}

/// @nodoc
class _$BranchCopyWithImpl<$Res, $Val extends Branch>
    implements $BranchCopyWith<$Res> {
  _$BranchCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BranchImplCopyWith<$Res> implements $BranchCopyWith<$Res> {
  factory _$$BranchImplCopyWith(
          _$BranchImpl value, $Res Function(_$BranchImpl) then) =
      __$$BranchImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, String code});
}

/// @nodoc
class __$$BranchImplCopyWithImpl<$Res>
    extends _$BranchCopyWithImpl<$Res, _$BranchImpl>
    implements _$$BranchImplCopyWith<$Res> {
  __$$BranchImplCopyWithImpl(
      _$BranchImpl _value, $Res Function(_$BranchImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
  }) {
    return _then(_$BranchImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$BranchImpl extends _Branch {
  const _$BranchImpl({required this.id, required this.name, required this.code})
      : super._();

  factory _$BranchImpl.fromJson(Map<String, dynamic> json) =>
      _$$BranchImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String code;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BranchImplCopyWith<_$BranchImpl> get copyWith =>
      __$$BranchImplCopyWithImpl<_$BranchImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BranchImplToJson(
      this,
    );
  }
}

abstract class _Branch extends Branch {
  const factory _Branch(
      {required final int id,
      required final String name,
      required final String code}) = _$BranchImpl;
  const _Branch._() : super._();

  factory _Branch.fromJson(Map<String, dynamic> json) = _$BranchImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get code;
  @override
  @JsonKey(ignore: true)
  _$$BranchImplCopyWith<_$BranchImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Shift _$ShiftFromJson(Map<String, dynamic> json) {
  return _Shift.fromJson(json);
}

/// @nodoc
mixin _$Shift {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ShiftCopyWith<Shift> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShiftCopyWith<$Res> {
  factory $ShiftCopyWith(Shift value, $Res Function(Shift) then) =
      _$ShiftCopyWithImpl<$Res, Shift>;
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class _$ShiftCopyWithImpl<$Res, $Val extends Shift>
    implements $ShiftCopyWith<$Res> {
  _$ShiftCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ShiftImplCopyWith<$Res> implements $ShiftCopyWith<$Res> {
  factory _$$ShiftImplCopyWith(
          _$ShiftImpl value, $Res Function(_$ShiftImpl) then) =
      __$$ShiftImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class __$$ShiftImplCopyWithImpl<$Res>
    extends _$ShiftCopyWithImpl<$Res, _$ShiftImpl>
    implements _$$ShiftImplCopyWith<$Res> {
  __$$ShiftImplCopyWithImpl(
      _$ShiftImpl _value, $Res Function(_$ShiftImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$ShiftImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ShiftImpl extends _Shift {
  const _$ShiftImpl({required this.id, required this.name}) : super._();

  factory _$ShiftImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShiftImplFromJson(json);

  @override
  final int id;
  @override
  final String name;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ShiftImplCopyWith<_$ShiftImpl> get copyWith =>
      __$$ShiftImplCopyWithImpl<_$ShiftImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShiftImplToJson(
      this,
    );
  }
}

abstract class _Shift extends Shift {
  const factory _Shift({required final int id, required final String name}) =
      _$ShiftImpl;
  const _Shift._() : super._();

  factory _Shift.fromJson(Map<String, dynamic> json) = _$ShiftImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$ShiftImplCopyWith<_$ShiftImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Status _$StatusFromJson(Map<String, dynamic> json) {
  return _Status.fromJson(json);
}

/// @nodoc
mixin _$Status {
  String get value => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StatusCopyWith<Status> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StatusCopyWith<$Res> {
  factory $StatusCopyWith(Status value, $Res Function(Status) then) =
      _$StatusCopyWithImpl<$Res, Status>;
  @useResult
  $Res call({String value, String label});
}

/// @nodoc
class _$StatusCopyWithImpl<$Res, $Val extends Status>
    implements $StatusCopyWith<$Res> {
  _$StatusCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
  }) {
    return _then(_value.copyWith(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StatusImplCopyWith<$Res> implements $StatusCopyWith<$Res> {
  factory _$$StatusImplCopyWith(
          _$StatusImpl value, $Res Function(_$StatusImpl) then) =
      __$$StatusImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String value, String label});
}

/// @nodoc
class __$$StatusImplCopyWithImpl<$Res>
    extends _$StatusCopyWithImpl<$Res, _$StatusImpl>
    implements _$$StatusImplCopyWith<$Res> {
  __$$StatusImplCopyWithImpl(
      _$StatusImpl _value, $Res Function(_$StatusImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
  }) {
    return _then(_$StatusImpl(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$StatusImpl extends _Status {
  const _$StatusImpl({required this.value, required this.label}) : super._();

  factory _$StatusImpl.fromJson(Map<String, dynamic> json) =>
      _$$StatusImplFromJson(json);

  @override
  final String value;
  @override
  final String label;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StatusImplCopyWith<_$StatusImpl> get copyWith =>
      __$$StatusImplCopyWithImpl<_$StatusImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StatusImplToJson(
      this,
    );
  }
}

abstract class _Status extends Status {
  const factory _Status(
      {required final String value,
      required final String label}) = _$StatusImpl;
  const _Status._() : super._();

  factory _Status.fromJson(Map<String, dynamic> json) = _$StatusImpl.fromJson;

  @override
  String get value;
  @override
  String get label;
  @override
  @JsonKey(ignore: true)
  _$$StatusImplCopyWith<_$StatusImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

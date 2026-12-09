// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_currenttendance_users.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetCurrenttendanceUsers _$GetCurrenttendanceUsersFromJson(
    Map<String, dynamic> json) {
  return _GetCurrenttendanceUsers.fromJson(json);
}

/// @nodoc
mixin _$GetCurrenttendanceUsers {
  List<CurrentAttendanceUser> get data => throw _privateConstructorUsedError;
  Meta get meta => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GetCurrenttendanceUsersCopyWith<GetCurrenttendanceUsers> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetCurrenttendanceUsersCopyWith<$Res> {
  factory $GetCurrenttendanceUsersCopyWith(GetCurrenttendanceUsers value,
          $Res Function(GetCurrenttendanceUsers) then) =
      _$GetCurrenttendanceUsersCopyWithImpl<$Res, GetCurrenttendanceUsers>;
  @useResult
  $Res call({List<CurrentAttendanceUser> data, Meta meta});

  $MetaCopyWith<$Res> get meta;
}

/// @nodoc
class _$GetCurrenttendanceUsersCopyWithImpl<$Res,
        $Val extends GetCurrenttendanceUsers>
    implements $GetCurrenttendanceUsersCopyWith<$Res> {
  _$GetCurrenttendanceUsersCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? meta = null,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<CurrentAttendanceUser>,
      meta: null == meta
          ? _value.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as Meta,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MetaCopyWith<$Res> get meta {
    return $MetaCopyWith<$Res>(_value.meta, (value) {
      return _then(_value.copyWith(meta: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetCurrenttendanceUsersImplCopyWith<$Res>
    implements $GetCurrenttendanceUsersCopyWith<$Res> {
  factory _$$GetCurrenttendanceUsersImplCopyWith(
          _$GetCurrenttendanceUsersImpl value,
          $Res Function(_$GetCurrenttendanceUsersImpl) then) =
      __$$GetCurrenttendanceUsersImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<CurrentAttendanceUser> data, Meta meta});

  @override
  $MetaCopyWith<$Res> get meta;
}

/// @nodoc
class __$$GetCurrenttendanceUsersImplCopyWithImpl<$Res>
    extends _$GetCurrenttendanceUsersCopyWithImpl<$Res,
        _$GetCurrenttendanceUsersImpl>
    implements _$$GetCurrenttendanceUsersImplCopyWith<$Res> {
  __$$GetCurrenttendanceUsersImplCopyWithImpl(
      _$GetCurrenttendanceUsersImpl _value,
      $Res Function(_$GetCurrenttendanceUsersImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? meta = null,
  }) {
    return _then(_$GetCurrenttendanceUsersImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<CurrentAttendanceUser>,
      meta: null == meta
          ? _value.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as Meta,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$GetCurrenttendanceUsersImpl extends _GetCurrenttendanceUsers {
  const _$GetCurrenttendanceUsersImpl(
      {required final List<CurrentAttendanceUser> data, required this.meta})
      : _data = data,
        super._();

  factory _$GetCurrenttendanceUsersImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetCurrenttendanceUsersImplFromJson(json);

  final List<CurrentAttendanceUser> _data;
  @override
  List<CurrentAttendanceUser> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final Meta meta;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GetCurrenttendanceUsersImplCopyWith<_$GetCurrenttendanceUsersImpl>
      get copyWith => __$$GetCurrenttendanceUsersImplCopyWithImpl<
          _$GetCurrenttendanceUsersImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetCurrenttendanceUsersImplToJson(
      this,
    );
  }
}

abstract class _GetCurrenttendanceUsers extends GetCurrenttendanceUsers {
  const factory _GetCurrenttendanceUsers(
      {required final List<CurrentAttendanceUser> data,
      required final Meta meta}) = _$GetCurrenttendanceUsersImpl;
  const _GetCurrenttendanceUsers._() : super._();

  factory _GetCurrenttendanceUsers.fromJson(Map<String, dynamic> json) =
      _$GetCurrenttendanceUsersImpl.fromJson;

  @override
  List<CurrentAttendanceUser> get data;
  @override
  Meta get meta;
  @override
  @JsonKey(ignore: true)
  _$$GetCurrenttendanceUsersImplCopyWith<_$GetCurrenttendanceUsersImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CurrentAttendanceUser _$CurrentAttendanceUserFromJson(
    Map<String, dynamic> json) {
  return _CurrentAttendanceUser.fromJson(json);
}

/// @nodoc
mixin _$CurrentAttendanceUser {
  int get id => throw _privateConstructorUsedError;
  User get user => throw _privateConstructorUsedError;
  Branch? get branch => throw _privateConstructorUsedError;
  Shift? get shift => throw _privateConstructorUsedError;
  String get date => throw _privateConstructorUsedError;
  String? get check_in_at => throw _privateConstructorUsedError;
  String? get check_out_at => throw _privateConstructorUsedError;
  Checkinmethod? get check_in_method => throw _privateConstructorUsedError;
  Checkoutmethod? get check_out_method => throw _privateConstructorUsedError;
  String? get duty_reason => throw _privateConstructorUsedError;
  Status? get status => throw _privateConstructorUsedError;
  int? get late_minutes => throw _privateConstructorUsedError;
  int? get early_departure_minutes => throw _privateConstructorUsedError;
  int? get total_work_minutes => throw _privateConstructorUsedError;
  int? get overtime_minutes => throw _privateConstructorUsedError;
  bool? get is_open => throw _privateConstructorUsedError;
  bool? get is_working => throw _privateConstructorUsedError;
  int? get worked_minutes => throw _privateConstructorUsedError;
  String? get worked_time => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CurrentAttendanceUserCopyWith<CurrentAttendanceUser> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CurrentAttendanceUserCopyWith<$Res> {
  factory $CurrentAttendanceUserCopyWith(CurrentAttendanceUser value,
          $Res Function(CurrentAttendanceUser) then) =
      _$CurrentAttendanceUserCopyWithImpl<$Res, CurrentAttendanceUser>;
  @useResult
  $Res call(
      {int id,
      User user,
      Branch? branch,
      Shift? shift,
      String date,
      String? check_in_at,
      String? check_out_at,
      Checkinmethod? check_in_method,
      Checkoutmethod? check_out_method,
      String? duty_reason,
      Status? status,
      int? late_minutes,
      int? early_departure_minutes,
      int? total_work_minutes,
      int? overtime_minutes,
      bool? is_open,
      bool? is_working,
      int? worked_minutes,
      String? worked_time});

  $UserCopyWith<$Res> get user;
  $BranchCopyWith<$Res>? get branch;
  $ShiftCopyWith<$Res>? get shift;
  $CheckinmethodCopyWith<$Res>? get check_in_method;
  $CheckoutmethodCopyWith<$Res>? get check_out_method;
  $StatusCopyWith<$Res>? get status;
}

/// @nodoc
class _$CurrentAttendanceUserCopyWithImpl<$Res,
        $Val extends CurrentAttendanceUser>
    implements $CurrentAttendanceUserCopyWith<$Res> {
  _$CurrentAttendanceUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user = null,
    Object? branch = freezed,
    Object? shift = freezed,
    Object? date = null,
    Object? check_in_at = freezed,
    Object? check_out_at = freezed,
    Object? check_in_method = freezed,
    Object? check_out_method = freezed,
    Object? duty_reason = freezed,
    Object? status = freezed,
    Object? late_minutes = freezed,
    Object? early_departure_minutes = freezed,
    Object? total_work_minutes = freezed,
    Object? overtime_minutes = freezed,
    Object? is_open = freezed,
    Object? is_working = freezed,
    Object? worked_minutes = freezed,
    Object? worked_time = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User,
      branch: freezed == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as Branch?,
      shift: freezed == shift
          ? _value.shift
          : shift // ignore: cast_nullable_to_non_nullable
              as Shift?,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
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
      duty_reason: freezed == duty_reason
          ? _value.duty_reason
          : duty_reason // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as Status?,
      late_minutes: freezed == late_minutes
          ? _value.late_minutes
          : late_minutes // ignore: cast_nullable_to_non_nullable
              as int?,
      early_departure_minutes: freezed == early_departure_minutes
          ? _value.early_departure_minutes
          : early_departure_minutes // ignore: cast_nullable_to_non_nullable
              as int?,
      total_work_minutes: freezed == total_work_minutes
          ? _value.total_work_minutes
          : total_work_minutes // ignore: cast_nullable_to_non_nullable
              as int?,
      overtime_minutes: freezed == overtime_minutes
          ? _value.overtime_minutes
          : overtime_minutes // ignore: cast_nullable_to_non_nullable
              as int?,
      is_open: freezed == is_open
          ? _value.is_open
          : is_open // ignore: cast_nullable_to_non_nullable
              as bool?,
      is_working: freezed == is_working
          ? _value.is_working
          : is_working // ignore: cast_nullable_to_non_nullable
              as bool?,
      worked_minutes: freezed == worked_minutes
          ? _value.worked_minutes
          : worked_minutes // ignore: cast_nullable_to_non_nullable
              as int?,
      worked_time: freezed == worked_time
          ? _value.worked_time
          : worked_time // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res> get user {
    return $UserCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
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

  @override
  @pragma('vm:prefer-inline')
  $StatusCopyWith<$Res>? get status {
    if (_value.status == null) {
      return null;
    }

    return $StatusCopyWith<$Res>(_value.status!, (value) {
      return _then(_value.copyWith(status: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CurrentAttendanceUserImplCopyWith<$Res>
    implements $CurrentAttendanceUserCopyWith<$Res> {
  factory _$$CurrentAttendanceUserImplCopyWith(
          _$CurrentAttendanceUserImpl value,
          $Res Function(_$CurrentAttendanceUserImpl) then) =
      __$$CurrentAttendanceUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      User user,
      Branch? branch,
      Shift? shift,
      String date,
      String? check_in_at,
      String? check_out_at,
      Checkinmethod? check_in_method,
      Checkoutmethod? check_out_method,
      String? duty_reason,
      Status? status,
      int? late_minutes,
      int? early_departure_minutes,
      int? total_work_minutes,
      int? overtime_minutes,
      bool? is_open,
      bool? is_working,
      int? worked_minutes,
      String? worked_time});

  @override
  $UserCopyWith<$Res> get user;
  @override
  $BranchCopyWith<$Res>? get branch;
  @override
  $ShiftCopyWith<$Res>? get shift;
  @override
  $CheckinmethodCopyWith<$Res>? get check_in_method;
  @override
  $CheckoutmethodCopyWith<$Res>? get check_out_method;
  @override
  $StatusCopyWith<$Res>? get status;
}

/// @nodoc
class __$$CurrentAttendanceUserImplCopyWithImpl<$Res>
    extends _$CurrentAttendanceUserCopyWithImpl<$Res,
        _$CurrentAttendanceUserImpl>
    implements _$$CurrentAttendanceUserImplCopyWith<$Res> {
  __$$CurrentAttendanceUserImplCopyWithImpl(_$CurrentAttendanceUserImpl _value,
      $Res Function(_$CurrentAttendanceUserImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user = null,
    Object? branch = freezed,
    Object? shift = freezed,
    Object? date = null,
    Object? check_in_at = freezed,
    Object? check_out_at = freezed,
    Object? check_in_method = freezed,
    Object? check_out_method = freezed,
    Object? duty_reason = freezed,
    Object? status = freezed,
    Object? late_minutes = freezed,
    Object? early_departure_minutes = freezed,
    Object? total_work_minutes = freezed,
    Object? overtime_minutes = freezed,
    Object? is_open = freezed,
    Object? is_working = freezed,
    Object? worked_minutes = freezed,
    Object? worked_time = freezed,
  }) {
    return _then(_$CurrentAttendanceUserImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User,
      branch: freezed == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as Branch?,
      shift: freezed == shift
          ? _value.shift
          : shift // ignore: cast_nullable_to_non_nullable
              as Shift?,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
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
      duty_reason: freezed == duty_reason
          ? _value.duty_reason
          : duty_reason // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as Status?,
      late_minutes: freezed == late_minutes
          ? _value.late_minutes
          : late_minutes // ignore: cast_nullable_to_non_nullable
              as int?,
      early_departure_minutes: freezed == early_departure_minutes
          ? _value.early_departure_minutes
          : early_departure_minutes // ignore: cast_nullable_to_non_nullable
              as int?,
      total_work_minutes: freezed == total_work_minutes
          ? _value.total_work_minutes
          : total_work_minutes // ignore: cast_nullable_to_non_nullable
              as int?,
      overtime_minutes: freezed == overtime_minutes
          ? _value.overtime_minutes
          : overtime_minutes // ignore: cast_nullable_to_non_nullable
              as int?,
      is_open: freezed == is_open
          ? _value.is_open
          : is_open // ignore: cast_nullable_to_non_nullable
              as bool?,
      is_working: freezed == is_working
          ? _value.is_working
          : is_working // ignore: cast_nullable_to_non_nullable
              as bool?,
      worked_minutes: freezed == worked_minutes
          ? _value.worked_minutes
          : worked_minutes // ignore: cast_nullable_to_non_nullable
              as int?,
      worked_time: freezed == worked_time
          ? _value.worked_time
          : worked_time // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$CurrentAttendanceUserImpl extends _CurrentAttendanceUser {
  const _$CurrentAttendanceUserImpl(
      {required this.id,
      required this.user,
      required this.branch,
      required this.shift,
      required this.date,
      required this.check_in_at,
      required this.check_out_at,
      required this.check_in_method,
      required this.check_out_method,
      required this.duty_reason,
      required this.status,
      required this.late_minutes,
      required this.early_departure_minutes,
      required this.total_work_minutes,
      required this.overtime_minutes,
      required this.is_open,
      required this.is_working,
      required this.worked_minutes,
      required this.worked_time})
      : super._();

  factory _$CurrentAttendanceUserImpl.fromJson(Map<String, dynamic> json) =>
      _$$CurrentAttendanceUserImplFromJson(json);

  @override
  final int id;
  @override
  final User user;
  @override
  final Branch? branch;
  @override
  final Shift? shift;
  @override
  final String date;
  @override
  final String? check_in_at;
  @override
  final String? check_out_at;
  @override
  final Checkinmethod? check_in_method;
  @override
  final Checkoutmethod? check_out_method;
  @override
  final String? duty_reason;
  @override
  final Status? status;
  @override
  final int? late_minutes;
  @override
  final int? early_departure_minutes;
  @override
  final int? total_work_minutes;
  @override
  final int? overtime_minutes;
  @override
  final bool? is_open;
  @override
  final bool? is_working;
  @override
  final int? worked_minutes;
  @override
  final String? worked_time;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CurrentAttendanceUserImplCopyWith<_$CurrentAttendanceUserImpl>
      get copyWith => __$$CurrentAttendanceUserImplCopyWithImpl<
          _$CurrentAttendanceUserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CurrentAttendanceUserImplToJson(
      this,
    );
  }
}

abstract class _CurrentAttendanceUser extends CurrentAttendanceUser {
  const factory _CurrentAttendanceUser(
      {required final int id,
      required final User user,
      required final Branch? branch,
      required final Shift? shift,
      required final String date,
      required final String? check_in_at,
      required final String? check_out_at,
      required final Checkinmethod? check_in_method,
      required final Checkoutmethod? check_out_method,
      required final String? duty_reason,
      required final Status? status,
      required final int? late_minutes,
      required final int? early_departure_minutes,
      required final int? total_work_minutes,
      required final int? overtime_minutes,
      required final bool? is_open,
      required final bool? is_working,
      required final int? worked_minutes,
      required final String? worked_time}) = _$CurrentAttendanceUserImpl;
  const _CurrentAttendanceUser._() : super._();

  factory _CurrentAttendanceUser.fromJson(Map<String, dynamic> json) =
      _$CurrentAttendanceUserImpl.fromJson;

  @override
  int get id;
  @override
  User get user;
  @override
  Branch? get branch;
  @override
  Shift? get shift;
  @override
  String get date;
  @override
  String? get check_in_at;
  @override
  String? get check_out_at;
  @override
  Checkinmethod? get check_in_method;
  @override
  Checkoutmethod? get check_out_method;
  @override
  String? get duty_reason;
  @override
  Status? get status;
  @override
  int? get late_minutes;
  @override
  int? get early_departure_minutes;
  @override
  int? get total_work_minutes;
  @override
  int? get overtime_minutes;
  @override
  bool? get is_open;
  @override
  bool? get is_working;
  @override
  int? get worked_minutes;
  @override
  String? get worked_time;
  @override
  @JsonKey(ignore: true)
  _$$CurrentAttendanceUserImplCopyWith<_$CurrentAttendanceUserImpl>
      get copyWith => throw _privateConstructorUsedError;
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

Checkinmethod _$CheckinmethodFromJson(Map<String, dynamic> json) {
  return _Checkinmethod.fromJson(json);
}

/// @nodoc
mixin _$Checkinmethod {
  String get value => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CheckinmethodCopyWith<Checkinmethod> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckinmethodCopyWith<$Res> {
  factory $CheckinmethodCopyWith(
          Checkinmethod value, $Res Function(Checkinmethod) then) =
      _$CheckinmethodCopyWithImpl<$Res, Checkinmethod>;
  @useResult
  $Res call({String value, String label});
}

/// @nodoc
class _$CheckinmethodCopyWithImpl<$Res, $Val extends Checkinmethod>
    implements $CheckinmethodCopyWith<$Res> {
  _$CheckinmethodCopyWithImpl(this._value, this._then);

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
abstract class _$$CheckinmethodImplCopyWith<$Res>
    implements $CheckinmethodCopyWith<$Res> {
  factory _$$CheckinmethodImplCopyWith(
          _$CheckinmethodImpl value, $Res Function(_$CheckinmethodImpl) then) =
      __$$CheckinmethodImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String value, String label});
}

/// @nodoc
class __$$CheckinmethodImplCopyWithImpl<$Res>
    extends _$CheckinmethodCopyWithImpl<$Res, _$CheckinmethodImpl>
    implements _$$CheckinmethodImplCopyWith<$Res> {
  __$$CheckinmethodImplCopyWithImpl(
      _$CheckinmethodImpl _value, $Res Function(_$CheckinmethodImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
  }) {
    return _then(_$CheckinmethodImpl(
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
class _$CheckinmethodImpl extends _Checkinmethod {
  const _$CheckinmethodImpl({required this.value, required this.label})
      : super._();

  factory _$CheckinmethodImpl.fromJson(Map<String, dynamic> json) =>
      _$$CheckinmethodImplFromJson(json);

  @override
  final String value;
  @override
  final String label;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckinmethodImplCopyWith<_$CheckinmethodImpl> get copyWith =>
      __$$CheckinmethodImplCopyWithImpl<_$CheckinmethodImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CheckinmethodImplToJson(
      this,
    );
  }
}

abstract class _Checkinmethod extends Checkinmethod {
  const factory _Checkinmethod(
      {required final String value,
      required final String label}) = _$CheckinmethodImpl;
  const _Checkinmethod._() : super._();

  factory _Checkinmethod.fromJson(Map<String, dynamic> json) =
      _$CheckinmethodImpl.fromJson;

  @override
  String get value;
  @override
  String get label;
  @override
  @JsonKey(ignore: true)
  _$$CheckinmethodImplCopyWith<_$CheckinmethodImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Checkoutmethod _$CheckoutmethodFromJson(Map<String, dynamic> json) {
  return _Checkoutmethod.fromJson(json);
}

/// @nodoc
mixin _$Checkoutmethod {
  String get value => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CheckoutmethodCopyWith<Checkoutmethod> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckoutmethodCopyWith<$Res> {
  factory $CheckoutmethodCopyWith(
          Checkoutmethod value, $Res Function(Checkoutmethod) then) =
      _$CheckoutmethodCopyWithImpl<$Res, Checkoutmethod>;
  @useResult
  $Res call({String value, String label});
}

/// @nodoc
class _$CheckoutmethodCopyWithImpl<$Res, $Val extends Checkoutmethod>
    implements $CheckoutmethodCopyWith<$Res> {
  _$CheckoutmethodCopyWithImpl(this._value, this._then);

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
abstract class _$$CheckoutmethodImplCopyWith<$Res>
    implements $CheckoutmethodCopyWith<$Res> {
  factory _$$CheckoutmethodImplCopyWith(_$CheckoutmethodImpl value,
          $Res Function(_$CheckoutmethodImpl) then) =
      __$$CheckoutmethodImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String value, String label});
}

/// @nodoc
class __$$CheckoutmethodImplCopyWithImpl<$Res>
    extends _$CheckoutmethodCopyWithImpl<$Res, _$CheckoutmethodImpl>
    implements _$$CheckoutmethodImplCopyWith<$Res> {
  __$$CheckoutmethodImplCopyWithImpl(
      _$CheckoutmethodImpl _value, $Res Function(_$CheckoutmethodImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
  }) {
    return _then(_$CheckoutmethodImpl(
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
class _$CheckoutmethodImpl extends _Checkoutmethod {
  const _$CheckoutmethodImpl({required this.value, required this.label})
      : super._();

  factory _$CheckoutmethodImpl.fromJson(Map<String, dynamic> json) =>
      _$$CheckoutmethodImplFromJson(json);

  @override
  final String value;
  @override
  final String label;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckoutmethodImplCopyWith<_$CheckoutmethodImpl> get copyWith =>
      __$$CheckoutmethodImplCopyWithImpl<_$CheckoutmethodImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CheckoutmethodImplToJson(
      this,
    );
  }
}

abstract class _Checkoutmethod extends Checkoutmethod {
  const factory _Checkoutmethod(
      {required final String value,
      required final String label}) = _$CheckoutmethodImpl;
  const _Checkoutmethod._() : super._();

  factory _Checkoutmethod.fromJson(Map<String, dynamic> json) =
      _$CheckoutmethodImpl.fromJson;

  @override
  String get value;
  @override
  String get label;
  @override
  @JsonKey(ignore: true)
  _$$CheckoutmethodImplCopyWith<_$CheckoutmethodImpl> get copyWith =>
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

Meta _$MetaFromJson(Map<String, dynamic> json) {
  return _Meta.fromJson(json);
}

/// @nodoc
mixin _$Meta {
  int get current_page => throw _privateConstructorUsedError;
  int get last_page => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MetaCopyWith<Meta> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MetaCopyWith<$Res> {
  factory $MetaCopyWith(Meta value, $Res Function(Meta) then) =
      _$MetaCopyWithImpl<$Res, Meta>;
  @useResult
  $Res call({int current_page, int last_page, int total});
}

/// @nodoc
class _$MetaCopyWithImpl<$Res, $Val extends Meta>
    implements $MetaCopyWith<$Res> {
  _$MetaCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? current_page = null,
    Object? last_page = null,
    Object? total = null,
  }) {
    return _then(_value.copyWith(
      current_page: null == current_page
          ? _value.current_page
          : current_page // ignore: cast_nullable_to_non_nullable
              as int,
      last_page: null == last_page
          ? _value.last_page
          : last_page // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MetaImplCopyWith<$Res> implements $MetaCopyWith<$Res> {
  factory _$$MetaImplCopyWith(
          _$MetaImpl value, $Res Function(_$MetaImpl) then) =
      __$$MetaImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int current_page, int last_page, int total});
}

/// @nodoc
class __$$MetaImplCopyWithImpl<$Res>
    extends _$MetaCopyWithImpl<$Res, _$MetaImpl>
    implements _$$MetaImplCopyWith<$Res> {
  __$$MetaImplCopyWithImpl(_$MetaImpl _value, $Res Function(_$MetaImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? current_page = null,
    Object? last_page = null,
    Object? total = null,
  }) {
    return _then(_$MetaImpl(
      current_page: null == current_page
          ? _value.current_page
          : current_page // ignore: cast_nullable_to_non_nullable
              as int,
      last_page: null == last_page
          ? _value.last_page
          : last_page // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$MetaImpl extends _Meta {
  const _$MetaImpl(
      {required this.current_page,
      required this.last_page,
      required this.total})
      : super._();

  factory _$MetaImpl.fromJson(Map<String, dynamic> json) =>
      _$$MetaImplFromJson(json);

  @override
  final int current_page;
  @override
  final int last_page;
  @override
  final int total;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MetaImplCopyWith<_$MetaImpl> get copyWith =>
      __$$MetaImplCopyWithImpl<_$MetaImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MetaImplToJson(
      this,
    );
  }
}

abstract class _Meta extends Meta {
  const factory _Meta(
      {required final int current_page,
      required final int last_page,
      required final int total}) = _$MetaImpl;
  const _Meta._() : super._();

  factory _Meta.fromJson(Map<String, dynamic> json) = _$MetaImpl.fromJson;

  @override
  int get current_page;
  @override
  int get last_page;
  @override
  int get total;
  @override
  @JsonKey(ignore: true)
  _$$MetaImplCopyWith<_$MetaImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

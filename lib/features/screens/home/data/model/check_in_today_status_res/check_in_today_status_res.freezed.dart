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
  Branch? get branch => throw _privateConstructorUsedError;
  Shift? get shift => throw _privateConstructorUsedError;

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
      Branch? branch,
      Shift? shift});

  $ActiveattendanceCopyWith<$Res>? get active_attendance;
  $BranchCopyWith<$Res>? get branch;
  $ShiftCopyWith<$Res>? get shift;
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
    Object? branch = freezed,
    Object? shift = freezed,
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
      branch: freezed == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as Branch?,
      shift: freezed == shift
          ? _value.shift
          : shift // ignore: cast_nullable_to_non_nullable
              as Shift?,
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
      Branch? branch,
      Shift? shift});

  @override
  $ActiveattendanceCopyWith<$Res>? get active_attendance;
  @override
  $BranchCopyWith<$Res>? get branch;
  @override
  $ShiftCopyWith<$Res>? get shift;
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
    Object? branch = freezed,
    Object? shift = freezed,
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
      branch: freezed == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as Branch?,
      shift: freezed == shift
          ? _value.shift
          : shift // ignore: cast_nullable_to_non_nullable
              as Shift?,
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
      required this.branch,
      required this.shift})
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
  final Branch? branch;
  @override
  final Shift? shift;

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
      required final Branch? branch,
      required final Shift? shift}) = _$CheckInTodayStatusResImpl;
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
  Branch? get branch;
  @override
  Shift? get shift;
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

Branch _$BranchFromJson(Map<String, dynamic> json) {
  return _Branch.fromJson(json);
}

/// @nodoc
mixin _$Branch {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  int get geofence_radius_meters => throw _privateConstructorUsedError;
  String get qr_secret => throw _privateConstructorUsedError;
  String get qr_token => throw _privateConstructorUsedError;
  String get qr_generated_at => throw _privateConstructorUsedError;
  bool get is_active => throw _privateConstructorUsedError;
  dynamic get deleted_at => throw _privateConstructorUsedError;
  String get created_at => throw _privateConstructorUsedError;
  String get updated_at => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BranchCopyWith<Branch> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BranchCopyWith<$Res> {
  factory $BranchCopyWith(Branch value, $Res Function(Branch) then) =
      _$BranchCopyWithImpl<$Res, Branch>;
  @useResult
  $Res call(
      {int id,
      String name,
      String code,
      String? address,
      double latitude,
      double longitude,
      int geofence_radius_meters,
      String qr_secret,
      String qr_token,
      String qr_generated_at,
      bool is_active,
      dynamic deleted_at,
      String created_at,
      String updated_at});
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
    Object? address = freezed,
    Object? latitude = null,
    Object? longitude = null,
    Object? geofence_radius_meters = null,
    Object? qr_secret = null,
    Object? qr_token = null,
    Object? qr_generated_at = null,
    Object? is_active = null,
    Object? deleted_at = freezed,
    Object? created_at = null,
    Object? updated_at = null,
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
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      geofence_radius_meters: null == geofence_radius_meters
          ? _value.geofence_radius_meters
          : geofence_radius_meters // ignore: cast_nullable_to_non_nullable
              as int,
      qr_secret: null == qr_secret
          ? _value.qr_secret
          : qr_secret // ignore: cast_nullable_to_non_nullable
              as String,
      qr_token: null == qr_token
          ? _value.qr_token
          : qr_token // ignore: cast_nullable_to_non_nullable
              as String,
      qr_generated_at: null == qr_generated_at
          ? _value.qr_generated_at
          : qr_generated_at // ignore: cast_nullable_to_non_nullable
              as String,
      is_active: null == is_active
          ? _value.is_active
          : is_active // ignore: cast_nullable_to_non_nullable
              as bool,
      deleted_at: freezed == deleted_at
          ? _value.deleted_at
          : deleted_at // ignore: cast_nullable_to_non_nullable
              as dynamic,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
      updated_at: null == updated_at
          ? _value.updated_at
          : updated_at // ignore: cast_nullable_to_non_nullable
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
  $Res call(
      {int id,
      String name,
      String code,
      String? address,
      double latitude,
      double longitude,
      int geofence_radius_meters,
      String qr_secret,
      String qr_token,
      String qr_generated_at,
      bool is_active,
      dynamic deleted_at,
      String created_at,
      String updated_at});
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
    Object? address = freezed,
    Object? latitude = null,
    Object? longitude = null,
    Object? geofence_radius_meters = null,
    Object? qr_secret = null,
    Object? qr_token = null,
    Object? qr_generated_at = null,
    Object? is_active = null,
    Object? deleted_at = freezed,
    Object? created_at = null,
    Object? updated_at = null,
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
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      geofence_radius_meters: null == geofence_radius_meters
          ? _value.geofence_radius_meters
          : geofence_radius_meters // ignore: cast_nullable_to_non_nullable
              as int,
      qr_secret: null == qr_secret
          ? _value.qr_secret
          : qr_secret // ignore: cast_nullable_to_non_nullable
              as String,
      qr_token: null == qr_token
          ? _value.qr_token
          : qr_token // ignore: cast_nullable_to_non_nullable
              as String,
      qr_generated_at: null == qr_generated_at
          ? _value.qr_generated_at
          : qr_generated_at // ignore: cast_nullable_to_non_nullable
              as String,
      is_active: null == is_active
          ? _value.is_active
          : is_active // ignore: cast_nullable_to_non_nullable
              as bool,
      deleted_at: freezed == deleted_at
          ? _value.deleted_at
          : deleted_at // ignore: cast_nullable_to_non_nullable
              as dynamic,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
      updated_at: null == updated_at
          ? _value.updated_at
          : updated_at // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$BranchImpl extends _Branch {
  const _$BranchImpl(
      {required this.id,
      required this.name,
      required this.code,
      required this.address,
      required this.latitude,
      required this.longitude,
      required this.geofence_radius_meters,
      required this.qr_secret,
      required this.qr_token,
      required this.qr_generated_at,
      required this.is_active,
      required this.deleted_at,
      required this.created_at,
      required this.updated_at})
      : super._();

  factory _$BranchImpl.fromJson(Map<String, dynamic> json) =>
      _$$BranchImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String code;
  @override
  final String? address;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final int geofence_radius_meters;
  @override
  final String qr_secret;
  @override
  final String qr_token;
  @override
  final String qr_generated_at;
  @override
  final bool is_active;
  @override
  final dynamic deleted_at;
  @override
  final String created_at;
  @override
  final String updated_at;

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
      required final String code,
      required final String? address,
      required final double latitude,
      required final double longitude,
      required final int geofence_radius_meters,
      required final String qr_secret,
      required final String qr_token,
      required final String qr_generated_at,
      required final bool is_active,
      required final dynamic deleted_at,
      required final String created_at,
      required final String updated_at}) = _$BranchImpl;
  const _Branch._() : super._();

  factory _Branch.fromJson(Map<String, dynamic> json) = _$BranchImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get code;
  @override
  String? get address;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  int get geofence_radius_meters;
  @override
  String get qr_secret;
  @override
  String get qr_token;
  @override
  String get qr_generated_at;
  @override
  bool get is_active;
  @override
  dynamic get deleted_at;
  @override
  String get created_at;
  @override
  String get updated_at;
  @override
  @JsonKey(ignore: true)
  _$$BranchImplCopyWith<_$BranchImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_pending_approval_leaves_res.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetPendingApprovalLeavesRes _$GetPendingApprovalLeavesResFromJson(
    Map<String, dynamic> json) {
  return _GetPendingApprovalLeavesRes.fromJson(json);
}

/// @nodoc
mixin _$GetPendingApprovalLeavesRes {
  int get current_page => throw _privateConstructorUsedError;
  List<PendingApprovalLeavesItem> get data =>
      throw _privateConstructorUsedError;
  int get last_page => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GetPendingApprovalLeavesResCopyWith<GetPendingApprovalLeavesRes>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetPendingApprovalLeavesResCopyWith<$Res> {
  factory $GetPendingApprovalLeavesResCopyWith(
          GetPendingApprovalLeavesRes value,
          $Res Function(GetPendingApprovalLeavesRes) then) =
      _$GetPendingApprovalLeavesResCopyWithImpl<$Res,
          GetPendingApprovalLeavesRes>;
  @useResult
  $Res call(
      {int current_page, List<PendingApprovalLeavesItem> data, int last_page});
}

/// @nodoc
class _$GetPendingApprovalLeavesResCopyWithImpl<$Res,
        $Val extends GetPendingApprovalLeavesRes>
    implements $GetPendingApprovalLeavesResCopyWith<$Res> {
  _$GetPendingApprovalLeavesResCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? current_page = null,
    Object? data = null,
    Object? last_page = null,
  }) {
    return _then(_value.copyWith(
      current_page: null == current_page
          ? _value.current_page
          : current_page // ignore: cast_nullable_to_non_nullable
              as int,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<PendingApprovalLeavesItem>,
      last_page: null == last_page
          ? _value.last_page
          : last_page // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetPendingApprovalLeavesResImplCopyWith<$Res>
    implements $GetPendingApprovalLeavesResCopyWith<$Res> {
  factory _$$GetPendingApprovalLeavesResImplCopyWith(
          _$GetPendingApprovalLeavesResImpl value,
          $Res Function(_$GetPendingApprovalLeavesResImpl) then) =
      __$$GetPendingApprovalLeavesResImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int current_page, List<PendingApprovalLeavesItem> data, int last_page});
}

/// @nodoc
class __$$GetPendingApprovalLeavesResImplCopyWithImpl<$Res>
    extends _$GetPendingApprovalLeavesResCopyWithImpl<$Res,
        _$GetPendingApprovalLeavesResImpl>
    implements _$$GetPendingApprovalLeavesResImplCopyWith<$Res> {
  __$$GetPendingApprovalLeavesResImplCopyWithImpl(
      _$GetPendingApprovalLeavesResImpl _value,
      $Res Function(_$GetPendingApprovalLeavesResImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? current_page = null,
    Object? data = null,
    Object? last_page = null,
  }) {
    return _then(_$GetPendingApprovalLeavesResImpl(
      current_page: null == current_page
          ? _value.current_page
          : current_page // ignore: cast_nullable_to_non_nullable
              as int,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<PendingApprovalLeavesItem>,
      last_page: null == last_page
          ? _value.last_page
          : last_page // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$GetPendingApprovalLeavesResImpl extends _GetPendingApprovalLeavesRes {
  const _$GetPendingApprovalLeavesResImpl(
      {required this.current_page,
      required final List<PendingApprovalLeavesItem> data,
      required this.last_page})
      : _data = data,
        super._();

  factory _$GetPendingApprovalLeavesResImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetPendingApprovalLeavesResImplFromJson(json);

  @override
  final int current_page;
  final List<PendingApprovalLeavesItem> _data;
  @override
  List<PendingApprovalLeavesItem> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final int last_page;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GetPendingApprovalLeavesResImplCopyWith<_$GetPendingApprovalLeavesResImpl>
      get copyWith => __$$GetPendingApprovalLeavesResImplCopyWithImpl<
          _$GetPendingApprovalLeavesResImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetPendingApprovalLeavesResImplToJson(
      this,
    );
  }
}

abstract class _GetPendingApprovalLeavesRes
    extends GetPendingApprovalLeavesRes {
  const factory _GetPendingApprovalLeavesRes(
      {required final int current_page,
      required final List<PendingApprovalLeavesItem> data,
      required final int last_page}) = _$GetPendingApprovalLeavesResImpl;
  const _GetPendingApprovalLeavesRes._() : super._();

  factory _GetPendingApprovalLeavesRes.fromJson(Map<String, dynamic> json) =
      _$GetPendingApprovalLeavesResImpl.fromJson;

  @override
  int get current_page;
  @override
  List<PendingApprovalLeavesItem> get data;
  @override
  int get last_page;
  @override
  @JsonKey(ignore: true)
  _$$GetPendingApprovalLeavesResImplCopyWith<_$GetPendingApprovalLeavesResImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PendingApprovalLeavesItem _$PendingApprovalLeavesItemFromJson(
    Map<String, dynamic> json) {
  return _PendingApprovalLeavesItem.fromJson(json);
}

/// @nodoc
mixin _$PendingApprovalLeavesItem {
  int get id => throw _privateConstructorUsedError;
  int get user_id => throw _privateConstructorUsedError;
  int get leave_type_id => throw _privateConstructorUsedError;
  String get start_date => throw _privateConstructorUsedError;
  String get end_date => throw _privateConstructorUsedError;
  String? get emergency_phone => throw _privateConstructorUsedError;
  double get total_days => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get attachment_url => throw _privateConstructorUsedError;
  User get user => throw _privateConstructorUsedError;
  LeaveTypeItem get leave_type => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PendingApprovalLeavesItemCopyWith<PendingApprovalLeavesItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PendingApprovalLeavesItemCopyWith<$Res> {
  factory $PendingApprovalLeavesItemCopyWith(PendingApprovalLeavesItem value,
          $Res Function(PendingApprovalLeavesItem) then) =
      _$PendingApprovalLeavesItemCopyWithImpl<$Res, PendingApprovalLeavesItem>;
  @useResult
  $Res call(
      {int id,
      int user_id,
      int leave_type_id,
      String start_date,
      String end_date,
      String? emergency_phone,
      double total_days,
      String reason,
      String status,
      String? attachment_url,
      User user,
      LeaveTypeItem leave_type});

  $UserCopyWith<$Res> get user;
  $LeaveTypeItemCopyWith<$Res> get leave_type;
}

/// @nodoc
class _$PendingApprovalLeavesItemCopyWithImpl<$Res,
        $Val extends PendingApprovalLeavesItem>
    implements $PendingApprovalLeavesItemCopyWith<$Res> {
  _$PendingApprovalLeavesItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user_id = null,
    Object? leave_type_id = null,
    Object? start_date = null,
    Object? end_date = null,
    Object? emergency_phone = freezed,
    Object? total_days = null,
    Object? reason = null,
    Object? status = null,
    Object? attachment_url = freezed,
    Object? user = null,
    Object? leave_type = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      user_id: null == user_id
          ? _value.user_id
          : user_id // ignore: cast_nullable_to_non_nullable
              as int,
      leave_type_id: null == leave_type_id
          ? _value.leave_type_id
          : leave_type_id // ignore: cast_nullable_to_non_nullable
              as int,
      start_date: null == start_date
          ? _value.start_date
          : start_date // ignore: cast_nullable_to_non_nullable
              as String,
      end_date: null == end_date
          ? _value.end_date
          : end_date // ignore: cast_nullable_to_non_nullable
              as String,
      emergency_phone: freezed == emergency_phone
          ? _value.emergency_phone
          : emergency_phone // ignore: cast_nullable_to_non_nullable
              as String?,
      total_days: null == total_days
          ? _value.total_days
          : total_days // ignore: cast_nullable_to_non_nullable
              as double,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      attachment_url: freezed == attachment_url
          ? _value.attachment_url
          : attachment_url // ignore: cast_nullable_to_non_nullable
              as String?,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User,
      leave_type: null == leave_type
          ? _value.leave_type
          : leave_type // ignore: cast_nullable_to_non_nullable
              as LeaveTypeItem,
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
  $LeaveTypeItemCopyWith<$Res> get leave_type {
    return $LeaveTypeItemCopyWith<$Res>(_value.leave_type, (value) {
      return _then(_value.copyWith(leave_type: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PendingApprovalLeavesItemImplCopyWith<$Res>
    implements $PendingApprovalLeavesItemCopyWith<$Res> {
  factory _$$PendingApprovalLeavesItemImplCopyWith(
          _$PendingApprovalLeavesItemImpl value,
          $Res Function(_$PendingApprovalLeavesItemImpl) then) =
      __$$PendingApprovalLeavesItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int user_id,
      int leave_type_id,
      String start_date,
      String end_date,
      String? emergency_phone,
      double total_days,
      String reason,
      String status,
      String? attachment_url,
      User user,
      LeaveTypeItem leave_type});

  @override
  $UserCopyWith<$Res> get user;
  @override
  $LeaveTypeItemCopyWith<$Res> get leave_type;
}

/// @nodoc
class __$$PendingApprovalLeavesItemImplCopyWithImpl<$Res>
    extends _$PendingApprovalLeavesItemCopyWithImpl<$Res,
        _$PendingApprovalLeavesItemImpl>
    implements _$$PendingApprovalLeavesItemImplCopyWith<$Res> {
  __$$PendingApprovalLeavesItemImplCopyWithImpl(
      _$PendingApprovalLeavesItemImpl _value,
      $Res Function(_$PendingApprovalLeavesItemImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user_id = null,
    Object? leave_type_id = null,
    Object? start_date = null,
    Object? end_date = null,
    Object? emergency_phone = freezed,
    Object? total_days = null,
    Object? reason = null,
    Object? status = null,
    Object? attachment_url = freezed,
    Object? user = null,
    Object? leave_type = null,
  }) {
    return _then(_$PendingApprovalLeavesItemImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      user_id: null == user_id
          ? _value.user_id
          : user_id // ignore: cast_nullable_to_non_nullable
              as int,
      leave_type_id: null == leave_type_id
          ? _value.leave_type_id
          : leave_type_id // ignore: cast_nullable_to_non_nullable
              as int,
      start_date: null == start_date
          ? _value.start_date
          : start_date // ignore: cast_nullable_to_non_nullable
              as String,
      end_date: null == end_date
          ? _value.end_date
          : end_date // ignore: cast_nullable_to_non_nullable
              as String,
      emergency_phone: freezed == emergency_phone
          ? _value.emergency_phone
          : emergency_phone // ignore: cast_nullable_to_non_nullable
              as String?,
      total_days: null == total_days
          ? _value.total_days
          : total_days // ignore: cast_nullable_to_non_nullable
              as double,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      attachment_url: freezed == attachment_url
          ? _value.attachment_url
          : attachment_url // ignore: cast_nullable_to_non_nullable
              as String?,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User,
      leave_type: null == leave_type
          ? _value.leave_type
          : leave_type // ignore: cast_nullable_to_non_nullable
              as LeaveTypeItem,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$PendingApprovalLeavesItemImpl extends _PendingApprovalLeavesItem {
  const _$PendingApprovalLeavesItemImpl(
      {required this.id,
      required this.user_id,
      required this.leave_type_id,
      required this.start_date,
      required this.end_date,
      required this.emergency_phone,
      required this.total_days,
      required this.reason,
      required this.status,
      required this.attachment_url,
      required this.user,
      required this.leave_type})
      : super._();

  factory _$PendingApprovalLeavesItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$PendingApprovalLeavesItemImplFromJson(json);

  @override
  final int id;
  @override
  final int user_id;
  @override
  final int leave_type_id;
  @override
  final String start_date;
  @override
  final String end_date;
  @override
  final String? emergency_phone;
  @override
  final double total_days;
  @override
  final String reason;
  @override
  final String status;
  @override
  final String? attachment_url;
  @override
  final User user;
  @override
  final LeaveTypeItem leave_type;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PendingApprovalLeavesItemImplCopyWith<_$PendingApprovalLeavesItemImpl>
      get copyWith => __$$PendingApprovalLeavesItemImplCopyWithImpl<
          _$PendingApprovalLeavesItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PendingApprovalLeavesItemImplToJson(
      this,
    );
  }
}

abstract class _PendingApprovalLeavesItem extends PendingApprovalLeavesItem {
  const factory _PendingApprovalLeavesItem(
          {required final int id,
          required final int user_id,
          required final int leave_type_id,
          required final String start_date,
          required final String end_date,
          required final String? emergency_phone,
          required final double total_days,
          required final String reason,
          required final String status,
          required final String? attachment_url,
          required final User user,
          required final LeaveTypeItem leave_type}) =
      _$PendingApprovalLeavesItemImpl;
  const _PendingApprovalLeavesItem._() : super._();

  factory _PendingApprovalLeavesItem.fromJson(Map<String, dynamic> json) =
      _$PendingApprovalLeavesItemImpl.fromJson;

  @override
  int get id;
  @override
  int get user_id;
  @override
  int get leave_type_id;
  @override
  String get start_date;
  @override
  String get end_date;
  @override
  String? get emergency_phone;
  @override
  double get total_days;
  @override
  String get reason;
  @override
  String get status;
  @override
  String? get attachment_url;
  @override
  User get user;
  @override
  LeaveTypeItem get leave_type;
  @override
  @JsonKey(ignore: true)
  _$$PendingApprovalLeavesItemImplCopyWith<_$PendingApprovalLeavesItemImpl>
      get copyWith => throw _privateConstructorUsedError;
}

User _$UserFromJson(Map<String, dynamic> json) {
  return _User.fromJson(json);
}

/// @nodoc
mixin _$User {
  int get id => throw _privateConstructorUsedError;
  String get employee_code => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserCopyWith<User> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) then) =
      _$UserCopyWithImpl<$Res, User>;
  @useResult
  $Res call(
      {int id, String employee_code, String name, String? email, String phone});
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
    Object? employee_code = null,
    Object? name = null,
    Object? email = freezed,
    Object? phone = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      employee_code: null == employee_code
          ? _value.employee_code
          : employee_code // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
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
  $Res call(
      {int id, String employee_code, String name, String? email, String phone});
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
    Object? employee_code = null,
    Object? name = null,
    Object? email = freezed,
    Object? phone = null,
  }) {
    return _then(_$UserImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      employee_code: null == employee_code
          ? _value.employee_code
          : employee_code // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$UserImpl extends _User {
  const _$UserImpl(
      {required this.id,
      required this.employee_code,
      required this.name,
      required this.email,
      required this.phone})
      : super._();

  factory _$UserImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserImplFromJson(json);

  @override
  final int id;
  @override
  final String employee_code;
  @override
  final String name;
  @override
  final String? email;
  @override
  final String phone;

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
      required final String employee_code,
      required final String name,
      required final String? email,
      required final String phone}) = _$UserImpl;
  const _User._() : super._();

  factory _User.fromJson(Map<String, dynamic> json) = _$UserImpl.fromJson;

  @override
  int get id;
  @override
  String get employee_code;
  @override
  String get name;
  @override
  String? get email;
  @override
  String get phone;
  @override
  @JsonKey(ignore: true)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

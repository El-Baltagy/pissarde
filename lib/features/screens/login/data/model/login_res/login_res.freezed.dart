// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_res.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LoginRes _$LoginResFromJson(Map<String, dynamic> json) {
  return _LoginRes.fromJson(json);
}

/// @nodoc
mixin _$LoginRes {
  String get message => throw _privateConstructorUsedError;
  String get token => throw _privateConstructorUsedError;
  String get token_type => throw _privateConstructorUsedError;
  User get user => throw _privateConstructorUsedError;
  bool get success => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LoginResCopyWith<LoginRes> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginResCopyWith<$Res> {
  factory $LoginResCopyWith(LoginRes value, $Res Function(LoginRes) then) =
      _$LoginResCopyWithImpl<$Res, LoginRes>;
  @useResult
  $Res call(
      {String message,
      String token,
      String token_type,
      User user,
      bool success});

  $UserCopyWith<$Res> get user;
}

/// @nodoc
class _$LoginResCopyWithImpl<$Res, $Val extends LoginRes>
    implements $LoginResCopyWith<$Res> {
  _$LoginResCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? token = null,
    Object? token_type = null,
    Object? user = null,
    Object? success = null,
  }) {
    return _then(_value.copyWith(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      token_type: null == token_type
          ? _value.token_type
          : token_type // ignore: cast_nullable_to_non_nullable
              as String,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User,
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res> get user {
    return $UserCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoginResImplCopyWith<$Res>
    implements $LoginResCopyWith<$Res> {
  factory _$$LoginResImplCopyWith(
          _$LoginResImpl value, $Res Function(_$LoginResImpl) then) =
      __$$LoginResImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String message,
      String token,
      String token_type,
      User user,
      bool success});

  @override
  $UserCopyWith<$Res> get user;
}

/// @nodoc
class __$$LoginResImplCopyWithImpl<$Res>
    extends _$LoginResCopyWithImpl<$Res, _$LoginResImpl>
    implements _$$LoginResImplCopyWith<$Res> {
  __$$LoginResImplCopyWithImpl(
      _$LoginResImpl _value, $Res Function(_$LoginResImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? token = null,
    Object? token_type = null,
    Object? user = null,
    Object? success = null,
  }) {
    return _then(_$LoginResImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      token_type: null == token_type
          ? _value.token_type
          : token_type // ignore: cast_nullable_to_non_nullable
              as String,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User,
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$LoginResImpl extends _LoginRes {
  const _$LoginResImpl(
      {required this.message,
      required this.token,
      required this.token_type,
      required this.user,
      required this.success})
      : super._();

  factory _$LoginResImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginResImplFromJson(json);

  @override
  final String message;
  @override
  final String token;
  @override
  final String token_type;
  @override
  final User user;
  @override
  final bool success;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginResImplCopyWith<_$LoginResImpl> get copyWith =>
      __$$LoginResImplCopyWithImpl<_$LoginResImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginResImplToJson(
      this,
    );
  }
}

abstract class _LoginRes extends LoginRes {
  const factory _LoginRes(
      {required final String message,
      required final String token,
      required final String token_type,
      required final User user,
      required final bool success}) = _$LoginResImpl;
  const _LoginRes._() : super._();

  factory _LoginRes.fromJson(Map<String, dynamic> json) =
      _$LoginResImpl.fromJson;

  @override
  String get message;
  @override
  String get token;
  @override
  String get token_type;
  @override
  User get user;
  @override
  bool get success;
  @override
  @JsonKey(ignore: true)
  _$$LoginResImplCopyWith<_$LoginResImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

User _$UserFromJson(Map<String, dynamic> json) {
  return _User.fromJson(json);
}

/// @nodoc
mixin _$User {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  bool? get is_working => throw _privateConstructorUsedError;
  String get employee_code => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  Role get role => throw _privateConstructorUsedError;
  Employeetype get employee_type => throw _privateConstructorUsedError;
  Worktype get work_type => throw _privateConstructorUsedError;
  Branch? get branch => throw _privateConstructorUsedError;
  dynamic get supervisor => throw _privateConstructorUsedError;
  Shift? get shift => throw _privateConstructorUsedError;
  dynamic get duty_authorized_branch_ids => throw _privateConstructorUsedError;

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
      {int id,
      String name,
      String? email,
      bool? is_working,
      String employee_code,
      String phone,
      Role role,
      Employeetype employee_type,
      Worktype work_type,
      Branch? branch,
      dynamic supervisor,
      Shift? shift,
      dynamic duty_authorized_branch_ids});

  $RoleCopyWith<$Res> get role;
  $EmployeetypeCopyWith<$Res> get employee_type;
  $WorktypeCopyWith<$Res> get work_type;
  $BranchCopyWith<$Res>? get branch;
  $ShiftCopyWith<$Res>? get shift;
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
    Object? email = freezed,
    Object? is_working = freezed,
    Object? employee_code = null,
    Object? phone = null,
    Object? role = null,
    Object? employee_type = null,
    Object? work_type = null,
    Object? branch = freezed,
    Object? supervisor = freezed,
    Object? shift = freezed,
    Object? duty_authorized_branch_ids = freezed,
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
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      is_working: freezed == is_working
          ? _value.is_working
          : is_working // ignore: cast_nullable_to_non_nullable
              as bool?,
      employee_code: null == employee_code
          ? _value.employee_code
          : employee_code // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as Role,
      employee_type: null == employee_type
          ? _value.employee_type
          : employee_type // ignore: cast_nullable_to_non_nullable
              as Employeetype,
      work_type: null == work_type
          ? _value.work_type
          : work_type // ignore: cast_nullable_to_non_nullable
              as Worktype,
      branch: freezed == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as Branch?,
      supervisor: freezed == supervisor
          ? _value.supervisor
          : supervisor // ignore: cast_nullable_to_non_nullable
              as dynamic,
      shift: freezed == shift
          ? _value.shift
          : shift // ignore: cast_nullable_to_non_nullable
              as Shift?,
      duty_authorized_branch_ids: freezed == duty_authorized_branch_ids
          ? _value.duty_authorized_branch_ids
          : duty_authorized_branch_ids // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $RoleCopyWith<$Res> get role {
    return $RoleCopyWith<$Res>(_value.role, (value) {
      return _then(_value.copyWith(role: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $EmployeetypeCopyWith<$Res> get employee_type {
    return $EmployeetypeCopyWith<$Res>(_value.employee_type, (value) {
      return _then(_value.copyWith(employee_type: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $WorktypeCopyWith<$Res> get work_type {
    return $WorktypeCopyWith<$Res>(_value.work_type, (value) {
      return _then(_value.copyWith(work_type: value) as $Val);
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
abstract class _$$UserImplCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$$UserImplCopyWith(
          _$UserImpl value, $Res Function(_$UserImpl) then) =
      __$$UserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      String? email,
      bool? is_working,
      String employee_code,
      String phone,
      Role role,
      Employeetype employee_type,
      Worktype work_type,
      Branch? branch,
      dynamic supervisor,
      Shift? shift,
      dynamic duty_authorized_branch_ids});

  @override
  $RoleCopyWith<$Res> get role;
  @override
  $EmployeetypeCopyWith<$Res> get employee_type;
  @override
  $WorktypeCopyWith<$Res> get work_type;
  @override
  $BranchCopyWith<$Res>? get branch;
  @override
  $ShiftCopyWith<$Res>? get shift;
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
    Object? email = freezed,
    Object? is_working = freezed,
    Object? employee_code = null,
    Object? phone = null,
    Object? role = null,
    Object? employee_type = null,
    Object? work_type = null,
    Object? branch = freezed,
    Object? supervisor = freezed,
    Object? shift = freezed,
    Object? duty_authorized_branch_ids = freezed,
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
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      is_working: freezed == is_working
          ? _value.is_working
          : is_working // ignore: cast_nullable_to_non_nullable
              as bool?,
      employee_code: null == employee_code
          ? _value.employee_code
          : employee_code // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as Role,
      employee_type: null == employee_type
          ? _value.employee_type
          : employee_type // ignore: cast_nullable_to_non_nullable
              as Employeetype,
      work_type: null == work_type
          ? _value.work_type
          : work_type // ignore: cast_nullable_to_non_nullable
              as Worktype,
      branch: freezed == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as Branch?,
      supervisor: freezed == supervisor
          ? _value.supervisor
          : supervisor // ignore: cast_nullable_to_non_nullable
              as dynamic,
      shift: freezed == shift
          ? _value.shift
          : shift // ignore: cast_nullable_to_non_nullable
              as Shift?,
      duty_authorized_branch_ids: freezed == duty_authorized_branch_ids
          ? _value.duty_authorized_branch_ids
          : duty_authorized_branch_ids // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$UserImpl extends _User {
  const _$UserImpl(
      {required this.id,
      required this.name,
      required this.email,
      required this.is_working,
      required this.employee_code,
      required this.phone,
      required this.role,
      required this.employee_type,
      required this.work_type,
      required this.branch,
      required this.supervisor,
      required this.shift,
      required this.duty_authorized_branch_ids})
      : super._();

  factory _$UserImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String? email;
  @override
  final bool? is_working;
  @override
  final String employee_code;
  @override
  final String phone;
  @override
  final Role role;
  @override
  final Employeetype employee_type;
  @override
  final Worktype work_type;
  @override
  final Branch? branch;
  @override
  final dynamic supervisor;
  @override
  final Shift? shift;
  @override
  final dynamic duty_authorized_branch_ids;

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
      required final String? email,
      required final bool? is_working,
      required final String employee_code,
      required final String phone,
      required final Role role,
      required final Employeetype employee_type,
      required final Worktype work_type,
      required final Branch? branch,
      required final dynamic supervisor,
      required final Shift? shift,
      required final dynamic duty_authorized_branch_ids}) = _$UserImpl;
  const _User._() : super._();

  factory _User.fromJson(Map<String, dynamic> json) = _$UserImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String? get email;
  @override
  bool? get is_working;
  @override
  String get employee_code;
  @override
  String get phone;
  @override
  Role get role;
  @override
  Employeetype get employee_type;
  @override
  Worktype get work_type;
  @override
  Branch? get branch;
  @override
  dynamic get supervisor;
  @override
  Shift? get shift;
  @override
  dynamic get duty_authorized_branch_ids;
  @override
  @JsonKey(ignore: true)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Role _$RoleFromJson(Map<String, dynamic> json) {
  return _Role.fromJson(json);
}

/// @nodoc
mixin _$Role {
  String get value => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RoleCopyWith<Role> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoleCopyWith<$Res> {
  factory $RoleCopyWith(Role value, $Res Function(Role) then) =
      _$RoleCopyWithImpl<$Res, Role>;
  @useResult
  $Res call({String value, String label});
}

/// @nodoc
class _$RoleCopyWithImpl<$Res, $Val extends Role>
    implements $RoleCopyWith<$Res> {
  _$RoleCopyWithImpl(this._value, this._then);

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
abstract class _$$RoleImplCopyWith<$Res> implements $RoleCopyWith<$Res> {
  factory _$$RoleImplCopyWith(
          _$RoleImpl value, $Res Function(_$RoleImpl) then) =
      __$$RoleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String value, String label});
}

/// @nodoc
class __$$RoleImplCopyWithImpl<$Res>
    extends _$RoleCopyWithImpl<$Res, _$RoleImpl>
    implements _$$RoleImplCopyWith<$Res> {
  __$$RoleImplCopyWithImpl(_$RoleImpl _value, $Res Function(_$RoleImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
  }) {
    return _then(_$RoleImpl(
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
class _$RoleImpl extends _Role {
  const _$RoleImpl({required this.value, required this.label}) : super._();

  factory _$RoleImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoleImplFromJson(json);

  @override
  final String value;
  @override
  final String label;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoleImplCopyWith<_$RoleImpl> get copyWith =>
      __$$RoleImplCopyWithImpl<_$RoleImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoleImplToJson(
      this,
    );
  }
}

abstract class _Role extends Role {
  const factory _Role(
      {required final String value, required final String label}) = _$RoleImpl;
  const _Role._() : super._();

  factory _Role.fromJson(Map<String, dynamic> json) = _$RoleImpl.fromJson;

  @override
  String get value;
  @override
  String get label;
  @override
  @JsonKey(ignore: true)
  _$$RoleImplCopyWith<_$RoleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Employeetype _$EmployeetypeFromJson(Map<String, dynamic> json) {
  return _Employeetype.fromJson(json);
}

/// @nodoc
mixin _$Employeetype {
  String get value => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EmployeetypeCopyWith<Employeetype> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeetypeCopyWith<$Res> {
  factory $EmployeetypeCopyWith(
          Employeetype value, $Res Function(Employeetype) then) =
      _$EmployeetypeCopyWithImpl<$Res, Employeetype>;
  @useResult
  $Res call({String value, String label});
}

/// @nodoc
class _$EmployeetypeCopyWithImpl<$Res, $Val extends Employeetype>
    implements $EmployeetypeCopyWith<$Res> {
  _$EmployeetypeCopyWithImpl(this._value, this._then);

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
abstract class _$$EmployeetypeImplCopyWith<$Res>
    implements $EmployeetypeCopyWith<$Res> {
  factory _$$EmployeetypeImplCopyWith(
          _$EmployeetypeImpl value, $Res Function(_$EmployeetypeImpl) then) =
      __$$EmployeetypeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String value, String label});
}

/// @nodoc
class __$$EmployeetypeImplCopyWithImpl<$Res>
    extends _$EmployeetypeCopyWithImpl<$Res, _$EmployeetypeImpl>
    implements _$$EmployeetypeImplCopyWith<$Res> {
  __$$EmployeetypeImplCopyWithImpl(
      _$EmployeetypeImpl _value, $Res Function(_$EmployeetypeImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
  }) {
    return _then(_$EmployeetypeImpl(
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
class _$EmployeetypeImpl extends _Employeetype {
  const _$EmployeetypeImpl({required this.value, required this.label})
      : super._();

  factory _$EmployeetypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmployeetypeImplFromJson(json);

  @override
  final String value;
  @override
  final String label;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeetypeImplCopyWith<_$EmployeetypeImpl> get copyWith =>
      __$$EmployeetypeImplCopyWithImpl<_$EmployeetypeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployeetypeImplToJson(
      this,
    );
  }
}

abstract class _Employeetype extends Employeetype {
  const factory _Employeetype(
      {required final String value,
      required final String label}) = _$EmployeetypeImpl;
  const _Employeetype._() : super._();

  factory _Employeetype.fromJson(Map<String, dynamic> json) =
      _$EmployeetypeImpl.fromJson;

  @override
  String get value;
  @override
  String get label;
  @override
  @JsonKey(ignore: true)
  _$$EmployeetypeImplCopyWith<_$EmployeetypeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Worktype _$WorktypeFromJson(Map<String, dynamic> json) {
  return _Worktype.fromJson(json);
}

/// @nodoc
mixin _$Worktype {
  String get value => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;
  bool get requires_qr => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WorktypeCopyWith<Worktype> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorktypeCopyWith<$Res> {
  factory $WorktypeCopyWith(Worktype value, $Res Function(Worktype) then) =
      _$WorktypeCopyWithImpl<$Res, Worktype>;
  @useResult
  $Res call({String value, String label, bool requires_qr});
}

/// @nodoc
class _$WorktypeCopyWithImpl<$Res, $Val extends Worktype>
    implements $WorktypeCopyWith<$Res> {
  _$WorktypeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
    Object? requires_qr = null,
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
      requires_qr: null == requires_qr
          ? _value.requires_qr
          : requires_qr // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorktypeImplCopyWith<$Res>
    implements $WorktypeCopyWith<$Res> {
  factory _$$WorktypeImplCopyWith(
          _$WorktypeImpl value, $Res Function(_$WorktypeImpl) then) =
      __$$WorktypeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String value, String label, bool requires_qr});
}

/// @nodoc
class __$$WorktypeImplCopyWithImpl<$Res>
    extends _$WorktypeCopyWithImpl<$Res, _$WorktypeImpl>
    implements _$$WorktypeImplCopyWith<$Res> {
  __$$WorktypeImplCopyWithImpl(
      _$WorktypeImpl _value, $Res Function(_$WorktypeImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
    Object? requires_qr = null,
  }) {
    return _then(_$WorktypeImpl(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      requires_qr: null == requires_qr
          ? _value.requires_qr
          : requires_qr // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$WorktypeImpl extends _Worktype {
  const _$WorktypeImpl(
      {required this.value, required this.label, required this.requires_qr})
      : super._();

  factory _$WorktypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorktypeImplFromJson(json);

  @override
  final String value;
  @override
  final String label;
  @override
  final bool requires_qr;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WorktypeImplCopyWith<_$WorktypeImpl> get copyWith =>
      __$$WorktypeImplCopyWithImpl<_$WorktypeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorktypeImplToJson(
      this,
    );
  }
}

abstract class _Worktype extends Worktype {
  const factory _Worktype(
      {required final String value,
      required final String label,
      required final bool requires_qr}) = _$WorktypeImpl;
  const _Worktype._() : super._();

  factory _Worktype.fromJson(Map<String, dynamic> json) =
      _$WorktypeImpl.fromJson;

  @override
  String get value;
  @override
  String get label;
  @override
  bool get requires_qr;
  @override
  @JsonKey(ignore: true)
  _$$WorktypeImplCopyWith<_$WorktypeImpl> get copyWith =>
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
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  int get geofence_radius_meters => throw _privateConstructorUsedError;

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
      double latitude,
      double longitude,
      int geofence_radius_meters});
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
    Object? latitude = null,
    Object? longitude = null,
    Object? geofence_radius_meters = null,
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
      double latitude,
      double longitude,
      int geofence_radius_meters});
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
    Object? latitude = null,
    Object? longitude = null,
    Object? geofence_radius_meters = null,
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
      required this.latitude,
      required this.longitude,
      required this.geofence_radius_meters})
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
  final double latitude;
  @override
  final double longitude;
  @override
  final int geofence_radius_meters;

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
      required final double latitude,
      required final double longitude,
      required final int geofence_radius_meters}) = _$BranchImpl;
  const _Branch._() : super._();

  factory _Branch.fromJson(Map<String, dynamic> json) = _$BranchImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get code;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  int get geofence_radius_meters;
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
  String get code => throw _privateConstructorUsedError;
  int get grace_period_minutes => throw _privateConstructorUsedError;
  int? get checkin_window_start_minutes => throw _privateConstructorUsedError;
  int? get checkin_window_end_minutes => throw _privateConstructorUsedError;
  int? get break_duration_minutes => throw _privateConstructorUsedError;
  int? get employees_count => throw _privateConstructorUsedError;
  bool? get is_active => throw _privateConstructorUsedError;
  bool? get extends_next_day => throw _privateConstructorUsedError;
  List<WeeklyscheduleItem> get weekly_schedule =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ShiftCopyWith<Shift> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShiftCopyWith<$Res> {
  factory $ShiftCopyWith(Shift value, $Res Function(Shift) then) =
      _$ShiftCopyWithImpl<$Res, Shift>;
  @useResult
  $Res call(
      {int id,
      String name,
      String code,
      int grace_period_minutes,
      int? checkin_window_start_minutes,
      int? checkin_window_end_minutes,
      int? break_duration_minutes,
      int? employees_count,
      bool? is_active,
      bool? extends_next_day,
      List<WeeklyscheduleItem> weekly_schedule});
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
    Object? code = null,
    Object? grace_period_minutes = null,
    Object? checkin_window_start_minutes = freezed,
    Object? checkin_window_end_minutes = freezed,
    Object? break_duration_minutes = freezed,
    Object? employees_count = freezed,
    Object? is_active = freezed,
    Object? extends_next_day = freezed,
    Object? weekly_schedule = null,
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
      grace_period_minutes: null == grace_period_minutes
          ? _value.grace_period_minutes
          : grace_period_minutes // ignore: cast_nullable_to_non_nullable
              as int,
      checkin_window_start_minutes: freezed == checkin_window_start_minutes
          ? _value.checkin_window_start_minutes
          : checkin_window_start_minutes // ignore: cast_nullable_to_non_nullable
              as int?,
      checkin_window_end_minutes: freezed == checkin_window_end_minutes
          ? _value.checkin_window_end_minutes
          : checkin_window_end_minutes // ignore: cast_nullable_to_non_nullable
              as int?,
      break_duration_minutes: freezed == break_duration_minutes
          ? _value.break_duration_minutes
          : break_duration_minutes // ignore: cast_nullable_to_non_nullable
              as int?,
      employees_count: freezed == employees_count
          ? _value.employees_count
          : employees_count // ignore: cast_nullable_to_non_nullable
              as int?,
      is_active: freezed == is_active
          ? _value.is_active
          : is_active // ignore: cast_nullable_to_non_nullable
              as bool?,
      extends_next_day: freezed == extends_next_day
          ? _value.extends_next_day
          : extends_next_day // ignore: cast_nullable_to_non_nullable
              as bool?,
      weekly_schedule: null == weekly_schedule
          ? _value.weekly_schedule
          : weekly_schedule // ignore: cast_nullable_to_non_nullable
              as List<WeeklyscheduleItem>,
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
  $Res call(
      {int id,
      String name,
      String code,
      int grace_period_minutes,
      int? checkin_window_start_minutes,
      int? checkin_window_end_minutes,
      int? break_duration_minutes,
      int? employees_count,
      bool? is_active,
      bool? extends_next_day,
      List<WeeklyscheduleItem> weekly_schedule});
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
    Object? code = null,
    Object? grace_period_minutes = null,
    Object? checkin_window_start_minutes = freezed,
    Object? checkin_window_end_minutes = freezed,
    Object? break_duration_minutes = freezed,
    Object? employees_count = freezed,
    Object? is_active = freezed,
    Object? extends_next_day = freezed,
    Object? weekly_schedule = null,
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
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      grace_period_minutes: null == grace_period_minutes
          ? _value.grace_period_minutes
          : grace_period_minutes // ignore: cast_nullable_to_non_nullable
              as int,
      checkin_window_start_minutes: freezed == checkin_window_start_minutes
          ? _value.checkin_window_start_minutes
          : checkin_window_start_minutes // ignore: cast_nullable_to_non_nullable
              as int?,
      checkin_window_end_minutes: freezed == checkin_window_end_minutes
          ? _value.checkin_window_end_minutes
          : checkin_window_end_minutes // ignore: cast_nullable_to_non_nullable
              as int?,
      break_duration_minutes: freezed == break_duration_minutes
          ? _value.break_duration_minutes
          : break_duration_minutes // ignore: cast_nullable_to_non_nullable
              as int?,
      employees_count: freezed == employees_count
          ? _value.employees_count
          : employees_count // ignore: cast_nullable_to_non_nullable
              as int?,
      is_active: freezed == is_active
          ? _value.is_active
          : is_active // ignore: cast_nullable_to_non_nullable
              as bool?,
      extends_next_day: freezed == extends_next_day
          ? _value.extends_next_day
          : extends_next_day // ignore: cast_nullable_to_non_nullable
              as bool?,
      weekly_schedule: null == weekly_schedule
          ? _value._weekly_schedule
          : weekly_schedule // ignore: cast_nullable_to_non_nullable
              as List<WeeklyscheduleItem>,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ShiftImpl extends _Shift {
  const _$ShiftImpl(
      {required this.id,
      required this.name,
      required this.code,
      required this.grace_period_minutes,
      required this.checkin_window_start_minutes,
      required this.checkin_window_end_minutes,
      required this.break_duration_minutes,
      required this.employees_count,
      required this.is_active,
      required this.extends_next_day,
      required final List<WeeklyscheduleItem> weekly_schedule})
      : _weekly_schedule = weekly_schedule,
        super._();

  factory _$ShiftImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShiftImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String code;
  @override
  final int grace_period_minutes;
  @override
  final int? checkin_window_start_minutes;
  @override
  final int? checkin_window_end_minutes;
  @override
  final int? break_duration_minutes;
  @override
  final int? employees_count;
  @override
  final bool? is_active;
  @override
  final bool? extends_next_day;
  final List<WeeklyscheduleItem> _weekly_schedule;
  @override
  List<WeeklyscheduleItem> get weekly_schedule {
    if (_weekly_schedule is EqualUnmodifiableListView) return _weekly_schedule;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_weekly_schedule);
  }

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
  const factory _Shift(
      {required final int id,
      required final String name,
      required final String code,
      required final int grace_period_minutes,
      required final int? checkin_window_start_minutes,
      required final int? checkin_window_end_minutes,
      required final int? break_duration_minutes,
      required final int? employees_count,
      required final bool? is_active,
      required final bool? extends_next_day,
      required final List<WeeklyscheduleItem> weekly_schedule}) = _$ShiftImpl;
  const _Shift._() : super._();

  factory _Shift.fromJson(Map<String, dynamic> json) = _$ShiftImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get code;
  @override
  int get grace_period_minutes;
  @override
  int? get checkin_window_start_minutes;
  @override
  int? get checkin_window_end_minutes;
  @override
  int? get break_duration_minutes;
  @override
  int? get employees_count;
  @override
  bool? get is_active;
  @override
  bool? get extends_next_day;
  @override
  List<WeeklyscheduleItem> get weekly_schedule;
  @override
  @JsonKey(ignore: true)
  _$$ShiftImplCopyWith<_$ShiftImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WeeklyscheduleItem _$WeeklyscheduleItemFromJson(Map<String, dynamic> json) {
  return _WeeklyscheduleItem.fromJson(json);
}

/// @nodoc
mixin _$WeeklyscheduleItem {
  int? get id => throw _privateConstructorUsedError;
  String? get start_time => throw _privateConstructorUsedError;
  String? get end_time => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WeeklyscheduleItemCopyWith<WeeklyscheduleItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WeeklyscheduleItemCopyWith<$Res> {
  factory $WeeklyscheduleItemCopyWith(
          WeeklyscheduleItem value, $Res Function(WeeklyscheduleItem) then) =
      _$WeeklyscheduleItemCopyWithImpl<$Res, WeeklyscheduleItem>;
  @useResult
  $Res call({int? id, String? start_time, String? end_time});
}

/// @nodoc
class _$WeeklyscheduleItemCopyWithImpl<$Res, $Val extends WeeklyscheduleItem>
    implements $WeeklyscheduleItemCopyWith<$Res> {
  _$WeeklyscheduleItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? start_time = freezed,
    Object? end_time = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      start_time: freezed == start_time
          ? _value.start_time
          : start_time // ignore: cast_nullable_to_non_nullable
              as String?,
      end_time: freezed == end_time
          ? _value.end_time
          : end_time // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WeeklyscheduleItemImplCopyWith<$Res>
    implements $WeeklyscheduleItemCopyWith<$Res> {
  factory _$$WeeklyscheduleItemImplCopyWith(_$WeeklyscheduleItemImpl value,
          $Res Function(_$WeeklyscheduleItemImpl) then) =
      __$$WeeklyscheduleItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? id, String? start_time, String? end_time});
}

/// @nodoc
class __$$WeeklyscheduleItemImplCopyWithImpl<$Res>
    extends _$WeeklyscheduleItemCopyWithImpl<$Res, _$WeeklyscheduleItemImpl>
    implements _$$WeeklyscheduleItemImplCopyWith<$Res> {
  __$$WeeklyscheduleItemImplCopyWithImpl(_$WeeklyscheduleItemImpl _value,
      $Res Function(_$WeeklyscheduleItemImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? start_time = freezed,
    Object? end_time = freezed,
  }) {
    return _then(_$WeeklyscheduleItemImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      start_time: freezed == start_time
          ? _value.start_time
          : start_time // ignore: cast_nullable_to_non_nullable
              as String?,
      end_time: freezed == end_time
          ? _value.end_time
          : end_time // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$WeeklyscheduleItemImpl extends _WeeklyscheduleItem {
  const _$WeeklyscheduleItemImpl(
      {required this.id, required this.start_time, required this.end_time})
      : super._();

  factory _$WeeklyscheduleItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$WeeklyscheduleItemImplFromJson(json);

  @override
  final int? id;
  @override
  final String? start_time;
  @override
  final String? end_time;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WeeklyscheduleItemImplCopyWith<_$WeeklyscheduleItemImpl> get copyWith =>
      __$$WeeklyscheduleItemImplCopyWithImpl<_$WeeklyscheduleItemImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WeeklyscheduleItemImplToJson(
      this,
    );
  }
}

abstract class _WeeklyscheduleItem extends WeeklyscheduleItem {
  const factory _WeeklyscheduleItem(
      {required final int? id,
      required final String? start_time,
      required final String? end_time}) = _$WeeklyscheduleItemImpl;
  const _WeeklyscheduleItem._() : super._();

  factory _WeeklyscheduleItem.fromJson(Map<String, dynamic> json) =
      _$WeeklyscheduleItemImpl.fromJson;

  @override
  int? get id;
  @override
  String? get start_time;
  @override
  String? get end_time;
  @override
  @JsonKey(ignore: true)
  _$$WeeklyscheduleItemImplCopyWith<_$WeeklyscheduleItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

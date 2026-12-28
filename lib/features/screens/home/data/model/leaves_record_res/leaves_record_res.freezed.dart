// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leaves_record_res.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LeavesRecordRes _$LeavesRecordResFromJson(Map<String, dynamic> json) {
  return _LeavesRecordRes.fromJson(json);
}

/// @nodoc
mixin _$LeavesRecordRes {
  List<LeavesRecordItem> get data => throw _privateConstructorUsedError;
  int get last_page => throw _privateConstructorUsedError;
  int get current_page => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LeavesRecordResCopyWith<LeavesRecordRes> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LeavesRecordResCopyWith<$Res> {
  factory $LeavesRecordResCopyWith(
          LeavesRecordRes value, $Res Function(LeavesRecordRes) then) =
      _$LeavesRecordResCopyWithImpl<$Res, LeavesRecordRes>;
  @useResult
  $Res call(
      {List<LeavesRecordItem> data,
      int last_page,
      int current_page,
      int total});
}

/// @nodoc
class _$LeavesRecordResCopyWithImpl<$Res, $Val extends LeavesRecordRes>
    implements $LeavesRecordResCopyWith<$Res> {
  _$LeavesRecordResCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? last_page = null,
    Object? current_page = null,
    Object? total = null,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<LeavesRecordItem>,
      last_page: null == last_page
          ? _value.last_page
          : last_page // ignore: cast_nullable_to_non_nullable
              as int,
      current_page: null == current_page
          ? _value.current_page
          : current_page // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LeavesRecordResImplCopyWith<$Res>
    implements $LeavesRecordResCopyWith<$Res> {
  factory _$$LeavesRecordResImplCopyWith(_$LeavesRecordResImpl value,
          $Res Function(_$LeavesRecordResImpl) then) =
      __$$LeavesRecordResImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<LeavesRecordItem> data,
      int last_page,
      int current_page,
      int total});
}

/// @nodoc
class __$$LeavesRecordResImplCopyWithImpl<$Res>
    extends _$LeavesRecordResCopyWithImpl<$Res, _$LeavesRecordResImpl>
    implements _$$LeavesRecordResImplCopyWith<$Res> {
  __$$LeavesRecordResImplCopyWithImpl(
      _$LeavesRecordResImpl _value, $Res Function(_$LeavesRecordResImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? last_page = null,
    Object? current_page = null,
    Object? total = null,
  }) {
    return _then(_$LeavesRecordResImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<LeavesRecordItem>,
      last_page: null == last_page
          ? _value.last_page
          : last_page // ignore: cast_nullable_to_non_nullable
              as int,
      current_page: null == current_page
          ? _value.current_page
          : current_page // ignore: cast_nullable_to_non_nullable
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
class _$LeavesRecordResImpl extends _LeavesRecordRes {
  const _$LeavesRecordResImpl(
      {required final List<LeavesRecordItem> data,
      required this.last_page,
      required this.current_page,
      required this.total})
      : _data = data,
        super._();

  factory _$LeavesRecordResImpl.fromJson(Map<String, dynamic> json) =>
      _$$LeavesRecordResImplFromJson(json);

  final List<LeavesRecordItem> _data;
  @override
  List<LeavesRecordItem> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final int last_page;
  @override
  final int current_page;
  @override
  final int total;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LeavesRecordResImplCopyWith<_$LeavesRecordResImpl> get copyWith =>
      __$$LeavesRecordResImplCopyWithImpl<_$LeavesRecordResImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LeavesRecordResImplToJson(
      this,
    );
  }
}

abstract class _LeavesRecordRes extends LeavesRecordRes {
  const factory _LeavesRecordRes(
      {required final List<LeavesRecordItem> data,
      required final int last_page,
      required final int current_page,
      required final int total}) = _$LeavesRecordResImpl;
  const _LeavesRecordRes._() : super._();

  factory _LeavesRecordRes.fromJson(Map<String, dynamic> json) =
      _$LeavesRecordResImpl.fromJson;

  @override
  List<LeavesRecordItem> get data;
  @override
  int get last_page;
  @override
  int get current_page;
  @override
  int get total;
  @override
  @JsonKey(ignore: true)
  _$$LeavesRecordResImplCopyWith<_$LeavesRecordResImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LeavesRecordItem _$LeavesRecordItemFromJson(Map<String, dynamic> json) {
  return _LeavesRecordItem.fromJson(json);
}

/// @nodoc
mixin _$LeavesRecordItem {
  int get id => throw _privateConstructorUsedError;
  int get user_id => throw _privateConstructorUsedError;
  int get leave_type_id => throw _privateConstructorUsedError;
  String? get start_date => throw _privateConstructorUsedError;
  String? get end_date => throw _privateConstructorUsedError;
  int? get total_days => throw _privateConstructorUsedError;
  int? get hours => throw _privateConstructorUsedError;
  String? get reason => throw _privateConstructorUsedError;
  int? get emergency_phone => throw _privateConstructorUsedError;
  String? get attachment_path => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get review_notes => throw _privateConstructorUsedError;
  String? get attachment_url => throw _privateConstructorUsedError;
  User get user => throw _privateConstructorUsedError;
  Leavetype? get leave_type => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LeavesRecordItemCopyWith<LeavesRecordItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LeavesRecordItemCopyWith<$Res> {
  factory $LeavesRecordItemCopyWith(
          LeavesRecordItem value, $Res Function(LeavesRecordItem) then) =
      _$LeavesRecordItemCopyWithImpl<$Res, LeavesRecordItem>;
  @useResult
  $Res call(
      {int id,
      int user_id,
      int leave_type_id,
      String? start_date,
      String? end_date,
      int? total_days,
      int? hours,
      String? reason,
      int? emergency_phone,
      String? attachment_path,
      String status,
      String? review_notes,
      String? attachment_url,
      User user,
      Leavetype? leave_type});

  $UserCopyWith<$Res> get user;
  $LeavetypeCopyWith<$Res>? get leave_type;
}

/// @nodoc
class _$LeavesRecordItemCopyWithImpl<$Res, $Val extends LeavesRecordItem>
    implements $LeavesRecordItemCopyWith<$Res> {
  _$LeavesRecordItemCopyWithImpl(this._value, this._then);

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
    Object? start_date = freezed,
    Object? end_date = freezed,
    Object? total_days = freezed,
    Object? hours = freezed,
    Object? reason = freezed,
    Object? emergency_phone = freezed,
    Object? attachment_path = freezed,
    Object? status = null,
    Object? review_notes = freezed,
    Object? attachment_url = freezed,
    Object? user = null,
    Object? leave_type = freezed,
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
      start_date: freezed == start_date
          ? _value.start_date
          : start_date // ignore: cast_nullable_to_non_nullable
              as String?,
      end_date: freezed == end_date
          ? _value.end_date
          : end_date // ignore: cast_nullable_to_non_nullable
              as String?,
      total_days: freezed == total_days
          ? _value.total_days
          : total_days // ignore: cast_nullable_to_non_nullable
              as int?,
      hours: freezed == hours
          ? _value.hours
          : hours // ignore: cast_nullable_to_non_nullable
              as int?,
      reason: freezed == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
      emergency_phone: freezed == emergency_phone
          ? _value.emergency_phone
          : emergency_phone // ignore: cast_nullable_to_non_nullable
              as int?,
      attachment_path: freezed == attachment_path
          ? _value.attachment_path
          : attachment_path // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      review_notes: freezed == review_notes
          ? _value.review_notes
          : review_notes // ignore: cast_nullable_to_non_nullable
              as String?,
      attachment_url: freezed == attachment_url
          ? _value.attachment_url
          : attachment_url // ignore: cast_nullable_to_non_nullable
              as String?,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User,
      leave_type: freezed == leave_type
          ? _value.leave_type
          : leave_type // ignore: cast_nullable_to_non_nullable
              as Leavetype?,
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
  $LeavetypeCopyWith<$Res>? get leave_type {
    if (_value.leave_type == null) {
      return null;
    }

    return $LeavetypeCopyWith<$Res>(_value.leave_type!, (value) {
      return _then(_value.copyWith(leave_type: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LeavesRecordItemImplCopyWith<$Res>
    implements $LeavesRecordItemCopyWith<$Res> {
  factory _$$LeavesRecordItemImplCopyWith(_$LeavesRecordItemImpl value,
          $Res Function(_$LeavesRecordItemImpl) then) =
      __$$LeavesRecordItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int user_id,
      int leave_type_id,
      String? start_date,
      String? end_date,
      int? total_days,
      int? hours,
      String? reason,
      int? emergency_phone,
      String? attachment_path,
      String status,
      String? review_notes,
      String? attachment_url,
      User user,
      Leavetype? leave_type});

  @override
  $UserCopyWith<$Res> get user;
  @override
  $LeavetypeCopyWith<$Res>? get leave_type;
}

/// @nodoc
class __$$LeavesRecordItemImplCopyWithImpl<$Res>
    extends _$LeavesRecordItemCopyWithImpl<$Res, _$LeavesRecordItemImpl>
    implements _$$LeavesRecordItemImplCopyWith<$Res> {
  __$$LeavesRecordItemImplCopyWithImpl(_$LeavesRecordItemImpl _value,
      $Res Function(_$LeavesRecordItemImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user_id = null,
    Object? leave_type_id = null,
    Object? start_date = freezed,
    Object? end_date = freezed,
    Object? total_days = freezed,
    Object? hours = freezed,
    Object? reason = freezed,
    Object? emergency_phone = freezed,
    Object? attachment_path = freezed,
    Object? status = null,
    Object? review_notes = freezed,
    Object? attachment_url = freezed,
    Object? user = null,
    Object? leave_type = freezed,
  }) {
    return _then(_$LeavesRecordItemImpl(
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
      start_date: freezed == start_date
          ? _value.start_date
          : start_date // ignore: cast_nullable_to_non_nullable
              as String?,
      end_date: freezed == end_date
          ? _value.end_date
          : end_date // ignore: cast_nullable_to_non_nullable
              as String?,
      total_days: freezed == total_days
          ? _value.total_days
          : total_days // ignore: cast_nullable_to_non_nullable
              as int?,
      hours: freezed == hours
          ? _value.hours
          : hours // ignore: cast_nullable_to_non_nullable
              as int?,
      reason: freezed == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
      emergency_phone: freezed == emergency_phone
          ? _value.emergency_phone
          : emergency_phone // ignore: cast_nullable_to_non_nullable
              as int?,
      attachment_path: freezed == attachment_path
          ? _value.attachment_path
          : attachment_path // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      review_notes: freezed == review_notes
          ? _value.review_notes
          : review_notes // ignore: cast_nullable_to_non_nullable
              as String?,
      attachment_url: freezed == attachment_url
          ? _value.attachment_url
          : attachment_url // ignore: cast_nullable_to_non_nullable
              as String?,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User,
      leave_type: freezed == leave_type
          ? _value.leave_type
          : leave_type // ignore: cast_nullable_to_non_nullable
              as Leavetype?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$LeavesRecordItemImpl extends _LeavesRecordItem {
  const _$LeavesRecordItemImpl(
      {required this.id,
      required this.user_id,
      required this.leave_type_id,
      required this.start_date,
      required this.end_date,
      required this.total_days,
      required this.hours,
      required this.reason,
      required this.emergency_phone,
      required this.attachment_path,
      required this.status,
      required this.review_notes,
      required this.attachment_url,
      required this.user,
      required this.leave_type})
      : super._();

  factory _$LeavesRecordItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$LeavesRecordItemImplFromJson(json);

  @override
  final int id;
  @override
  final int user_id;
  @override
  final int leave_type_id;
  @override
  final String? start_date;
  @override
  final String? end_date;
  @override
  final int? total_days;
  @override
  final int? hours;
  @override
  final String? reason;
  @override
  final int? emergency_phone;
  @override
  final String? attachment_path;
  @override
  final String status;
  @override
  final String? review_notes;
  @override
  final String? attachment_url;
  @override
  final User user;
  @override
  final Leavetype? leave_type;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LeavesRecordItemImplCopyWith<_$LeavesRecordItemImpl> get copyWith =>
      __$$LeavesRecordItemImplCopyWithImpl<_$LeavesRecordItemImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LeavesRecordItemImplToJson(
      this,
    );
  }
}

abstract class _LeavesRecordItem extends LeavesRecordItem {
  const factory _LeavesRecordItem(
      {required final int id,
      required final int user_id,
      required final int leave_type_id,
      required final String? start_date,
      required final String? end_date,
      required final int? total_days,
      required final int? hours,
      required final String? reason,
      required final int? emergency_phone,
      required final String? attachment_path,
      required final String status,
      required final String? review_notes,
      required final String? attachment_url,
      required final User user,
      required final Leavetype? leave_type}) = _$LeavesRecordItemImpl;
  const _LeavesRecordItem._() : super._();

  factory _LeavesRecordItem.fromJson(Map<String, dynamic> json) =
      _$LeavesRecordItemImpl.fromJson;

  @override
  int get id;
  @override
  int get user_id;
  @override
  int get leave_type_id;
  @override
  String? get start_date;
  @override
  String? get end_date;
  @override
  int? get total_days;
  @override
  int? get hours;
  @override
  String? get reason;
  @override
  int? get emergency_phone;
  @override
  String? get attachment_path;
  @override
  String get status;
  @override
  String? get review_notes;
  @override
  String? get attachment_url;
  @override
  User get user;
  @override
  Leavetype? get leave_type;
  @override
  @JsonKey(ignore: true)
  _$$LeavesRecordItemImplCopyWith<_$LeavesRecordItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Leavetype _$LeavetypeFromJson(Map<String, dynamic> json) {
  return _Leavetype.fromJson(json);
}

/// @nodoc
mixin _$Leavetype {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get name_ar => throw _privateConstructorUsedError;
  String get name_en => throw _privateConstructorUsedError;
  String get name_tr => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  int get default_days_per_year => throw _privateConstructorUsedError;
  int get default_days_over_5_years => throw _privateConstructorUsedError;
  bool get requires_attachment => throw _privateConstructorUsedError;
  bool get is_paid => throw _privateConstructorUsedError;
  bool get is_active => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LeavetypeCopyWith<Leavetype> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LeavetypeCopyWith<$Res> {
  factory $LeavetypeCopyWith(Leavetype value, $Res Function(Leavetype) then) =
      _$LeavetypeCopyWithImpl<$Res, Leavetype>;
  @useResult
  $Res call(
      {int id,
      String name,
      String name_ar,
      String name_en,
      String name_tr,
      String code,
      int default_days_per_year,
      int default_days_over_5_years,
      bool requires_attachment,
      bool is_paid,
      bool is_active,
      String description});
}

/// @nodoc
class _$LeavetypeCopyWithImpl<$Res, $Val extends Leavetype>
    implements $LeavetypeCopyWith<$Res> {
  _$LeavetypeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? name_ar = null,
    Object? name_en = null,
    Object? name_tr = null,
    Object? code = null,
    Object? default_days_per_year = null,
    Object? default_days_over_5_years = null,
    Object? requires_attachment = null,
    Object? is_paid = null,
    Object? is_active = null,
    Object? description = null,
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
      name_ar: null == name_ar
          ? _value.name_ar
          : name_ar // ignore: cast_nullable_to_non_nullable
              as String,
      name_en: null == name_en
          ? _value.name_en
          : name_en // ignore: cast_nullable_to_non_nullable
              as String,
      name_tr: null == name_tr
          ? _value.name_tr
          : name_tr // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      default_days_per_year: null == default_days_per_year
          ? _value.default_days_per_year
          : default_days_per_year // ignore: cast_nullable_to_non_nullable
              as int,
      default_days_over_5_years: null == default_days_over_5_years
          ? _value.default_days_over_5_years
          : default_days_over_5_years // ignore: cast_nullable_to_non_nullable
              as int,
      requires_attachment: null == requires_attachment
          ? _value.requires_attachment
          : requires_attachment // ignore: cast_nullable_to_non_nullable
              as bool,
      is_paid: null == is_paid
          ? _value.is_paid
          : is_paid // ignore: cast_nullable_to_non_nullable
              as bool,
      is_active: null == is_active
          ? _value.is_active
          : is_active // ignore: cast_nullable_to_non_nullable
              as bool,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LeavetypeImplCopyWith<$Res>
    implements $LeavetypeCopyWith<$Res> {
  factory _$$LeavetypeImplCopyWith(
          _$LeavetypeImpl value, $Res Function(_$LeavetypeImpl) then) =
      __$$LeavetypeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      String name_ar,
      String name_en,
      String name_tr,
      String code,
      int default_days_per_year,
      int default_days_over_5_years,
      bool requires_attachment,
      bool is_paid,
      bool is_active,
      String description});
}

/// @nodoc
class __$$LeavetypeImplCopyWithImpl<$Res>
    extends _$LeavetypeCopyWithImpl<$Res, _$LeavetypeImpl>
    implements _$$LeavetypeImplCopyWith<$Res> {
  __$$LeavetypeImplCopyWithImpl(
      _$LeavetypeImpl _value, $Res Function(_$LeavetypeImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? name_ar = null,
    Object? name_en = null,
    Object? name_tr = null,
    Object? code = null,
    Object? default_days_per_year = null,
    Object? default_days_over_5_years = null,
    Object? requires_attachment = null,
    Object? is_paid = null,
    Object? is_active = null,
    Object? description = null,
  }) {
    return _then(_$LeavetypeImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      name_ar: null == name_ar
          ? _value.name_ar
          : name_ar // ignore: cast_nullable_to_non_nullable
              as String,
      name_en: null == name_en
          ? _value.name_en
          : name_en // ignore: cast_nullable_to_non_nullable
              as String,
      name_tr: null == name_tr
          ? _value.name_tr
          : name_tr // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      default_days_per_year: null == default_days_per_year
          ? _value.default_days_per_year
          : default_days_per_year // ignore: cast_nullable_to_non_nullable
              as int,
      default_days_over_5_years: null == default_days_over_5_years
          ? _value.default_days_over_5_years
          : default_days_over_5_years // ignore: cast_nullable_to_non_nullable
              as int,
      requires_attachment: null == requires_attachment
          ? _value.requires_attachment
          : requires_attachment // ignore: cast_nullable_to_non_nullable
              as bool,
      is_paid: null == is_paid
          ? _value.is_paid
          : is_paid // ignore: cast_nullable_to_non_nullable
              as bool,
      is_active: null == is_active
          ? _value.is_active
          : is_active // ignore: cast_nullable_to_non_nullable
              as bool,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$LeavetypeImpl extends _Leavetype {
  const _$LeavetypeImpl(
      {required this.id,
      required this.name,
      required this.name_ar,
      required this.name_en,
      required this.name_tr,
      required this.code,
      required this.default_days_per_year,
      required this.default_days_over_5_years,
      required this.requires_attachment,
      required this.is_paid,
      required this.is_active,
      required this.description})
      : super._();

  factory _$LeavetypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$LeavetypeImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String name_ar;
  @override
  final String name_en;
  @override
  final String name_tr;
  @override
  final String code;
  @override
  final int default_days_per_year;
  @override
  final int default_days_over_5_years;
  @override
  final bool requires_attachment;
  @override
  final bool is_paid;
  @override
  final bool is_active;
  @override
  final String description;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LeavetypeImplCopyWith<_$LeavetypeImpl> get copyWith =>
      __$$LeavetypeImplCopyWithImpl<_$LeavetypeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LeavetypeImplToJson(
      this,
    );
  }
}

abstract class _Leavetype extends Leavetype {
  const factory _Leavetype(
      {required final int id,
      required final String name,
      required final String name_ar,
      required final String name_en,
      required final String name_tr,
      required final String code,
      required final int default_days_per_year,
      required final int default_days_over_5_years,
      required final bool requires_attachment,
      required final bool is_paid,
      required final bool is_active,
      required final String description}) = _$LeavetypeImpl;
  const _Leavetype._() : super._();

  factory _Leavetype.fromJson(Map<String, dynamic> json) =
      _$LeavetypeImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get name_ar;
  @override
  String get name_en;
  @override
  String get name_tr;
  @override
  String get code;
  @override
  int get default_days_per_year;
  @override
  int get default_days_over_5_years;
  @override
  bool get requires_attachment;
  @override
  bool get is_paid;
  @override
  bool get is_active;
  @override
  String get description;
  @override
  @JsonKey(ignore: true)
  _$$LeavetypeImplCopyWith<_$LeavetypeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

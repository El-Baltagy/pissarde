// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_leaves_balance_res.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetLeavesBalanceRes _$GetLeavesBalanceResFromJson(Map<String, dynamic> json) {
  return _GetLeavesBalanceRes.fromJson(json);
}

/// @nodoc
mixin _$GetLeavesBalanceRes {
  int get year => throw _privateConstructorUsedError;
  List<BalanceItem> get balances => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GetLeavesBalanceResCopyWith<GetLeavesBalanceRes> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetLeavesBalanceResCopyWith<$Res> {
  factory $GetLeavesBalanceResCopyWith(
          GetLeavesBalanceRes value, $Res Function(GetLeavesBalanceRes) then) =
      _$GetLeavesBalanceResCopyWithImpl<$Res, GetLeavesBalanceRes>;
  @useResult
  $Res call({int year, List<BalanceItem> balances});
}

/// @nodoc
class _$GetLeavesBalanceResCopyWithImpl<$Res, $Val extends GetLeavesBalanceRes>
    implements $GetLeavesBalanceResCopyWith<$Res> {
  _$GetLeavesBalanceResCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? year = null,
    Object? balances = null,
  }) {
    return _then(_value.copyWith(
      year: null == year
          ? _value.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
      balances: null == balances
          ? _value.balances
          : balances // ignore: cast_nullable_to_non_nullable
              as List<BalanceItem>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetLeavesBalanceResImplCopyWith<$Res>
    implements $GetLeavesBalanceResCopyWith<$Res> {
  factory _$$GetLeavesBalanceResImplCopyWith(_$GetLeavesBalanceResImpl value,
          $Res Function(_$GetLeavesBalanceResImpl) then) =
      __$$GetLeavesBalanceResImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int year, List<BalanceItem> balances});
}

/// @nodoc
class __$$GetLeavesBalanceResImplCopyWithImpl<$Res>
    extends _$GetLeavesBalanceResCopyWithImpl<$Res, _$GetLeavesBalanceResImpl>
    implements _$$GetLeavesBalanceResImplCopyWith<$Res> {
  __$$GetLeavesBalanceResImplCopyWithImpl(_$GetLeavesBalanceResImpl _value,
      $Res Function(_$GetLeavesBalanceResImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? year = null,
    Object? balances = null,
  }) {
    return _then(_$GetLeavesBalanceResImpl(
      year: null == year
          ? _value.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
      balances: null == balances
          ? _value._balances
          : balances // ignore: cast_nullable_to_non_nullable
              as List<BalanceItem>,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$GetLeavesBalanceResImpl extends _GetLeavesBalanceRes {
  const _$GetLeavesBalanceResImpl(
      {required this.year, required final List<BalanceItem> balances})
      : _balances = balances,
        super._();

  factory _$GetLeavesBalanceResImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetLeavesBalanceResImplFromJson(json);

  @override
  final int year;
  final List<BalanceItem> _balances;
  @override
  List<BalanceItem> get balances {
    if (_balances is EqualUnmodifiableListView) return _balances;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_balances);
  }

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GetLeavesBalanceResImplCopyWith<_$GetLeavesBalanceResImpl> get copyWith =>
      __$$GetLeavesBalanceResImplCopyWithImpl<_$GetLeavesBalanceResImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetLeavesBalanceResImplToJson(
      this,
    );
  }
}

abstract class _GetLeavesBalanceRes extends GetLeavesBalanceRes {
  const factory _GetLeavesBalanceRes(
      {required final int year,
      required final List<BalanceItem> balances}) = _$GetLeavesBalanceResImpl;
  const _GetLeavesBalanceRes._() : super._();

  factory _GetLeavesBalanceRes.fromJson(Map<String, dynamic> json) =
      _$GetLeavesBalanceResImpl.fromJson;

  @override
  int get year;
  @override
  List<BalanceItem> get balances;
  @override
  @JsonKey(ignore: true)
  _$$GetLeavesBalanceResImplCopyWith<_$GetLeavesBalanceResImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BalanceItem _$BalanceItemFromJson(Map<String, dynamic> json) {
  return _BalanceItem.fromJson(json);
}

/// @nodoc
mixin _$BalanceItem {
  int get id => throw _privateConstructorUsedError;
  int get user_id => throw _privateConstructorUsedError;
  int get leave_type_id => throw _privateConstructorUsedError;
  int get year => throw _privateConstructorUsedError;
  String get created_at => throw _privateConstructorUsedError;
  String get updated_at => throw _privateConstructorUsedError;
  LeaveTypeItem get leave_type => throw _privateConstructorUsedError;
  BreakDownItem? get allocated_breakdown => throw _privateConstructorUsedError;
  BreakDownItem? get used_breakdown => throw _privateConstructorUsedError;
  BreakDownItem? get pending_breakdown => throw _privateConstructorUsedError;
  BreakDownItem? get remaining_breakdown => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BalanceItemCopyWith<BalanceItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BalanceItemCopyWith<$Res> {
  factory $BalanceItemCopyWith(
          BalanceItem value, $Res Function(BalanceItem) then) =
      _$BalanceItemCopyWithImpl<$Res, BalanceItem>;
  @useResult
  $Res call(
      {int id,
      int user_id,
      int leave_type_id,
      int year,
      String created_at,
      String updated_at,
      LeaveTypeItem leave_type,
      BreakDownItem? allocated_breakdown,
      BreakDownItem? used_breakdown,
      BreakDownItem? pending_breakdown,
      BreakDownItem? remaining_breakdown});

  $LeaveTypeItemCopyWith<$Res> get leave_type;
  $BreakDownItemCopyWith<$Res>? get allocated_breakdown;
  $BreakDownItemCopyWith<$Res>? get used_breakdown;
  $BreakDownItemCopyWith<$Res>? get pending_breakdown;
  $BreakDownItemCopyWith<$Res>? get remaining_breakdown;
}

/// @nodoc
class _$BalanceItemCopyWithImpl<$Res, $Val extends BalanceItem>
    implements $BalanceItemCopyWith<$Res> {
  _$BalanceItemCopyWithImpl(this._value, this._then);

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
    Object? year = null,
    Object? created_at = null,
    Object? updated_at = null,
    Object? leave_type = null,
    Object? allocated_breakdown = freezed,
    Object? used_breakdown = freezed,
    Object? pending_breakdown = freezed,
    Object? remaining_breakdown = freezed,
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
      year: null == year
          ? _value.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
      updated_at: null == updated_at
          ? _value.updated_at
          : updated_at // ignore: cast_nullable_to_non_nullable
              as String,
      leave_type: null == leave_type
          ? _value.leave_type
          : leave_type // ignore: cast_nullable_to_non_nullable
              as LeaveTypeItem,
      allocated_breakdown: freezed == allocated_breakdown
          ? _value.allocated_breakdown
          : allocated_breakdown // ignore: cast_nullable_to_non_nullable
              as BreakDownItem?,
      used_breakdown: freezed == used_breakdown
          ? _value.used_breakdown
          : used_breakdown // ignore: cast_nullable_to_non_nullable
              as BreakDownItem?,
      pending_breakdown: freezed == pending_breakdown
          ? _value.pending_breakdown
          : pending_breakdown // ignore: cast_nullable_to_non_nullable
              as BreakDownItem?,
      remaining_breakdown: freezed == remaining_breakdown
          ? _value.remaining_breakdown
          : remaining_breakdown // ignore: cast_nullable_to_non_nullable
              as BreakDownItem?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LeaveTypeItemCopyWith<$Res> get leave_type {
    return $LeaveTypeItemCopyWith<$Res>(_value.leave_type, (value) {
      return _then(_value.copyWith(leave_type: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $BreakDownItemCopyWith<$Res>? get allocated_breakdown {
    if (_value.allocated_breakdown == null) {
      return null;
    }

    return $BreakDownItemCopyWith<$Res>(_value.allocated_breakdown!, (value) {
      return _then(_value.copyWith(allocated_breakdown: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $BreakDownItemCopyWith<$Res>? get used_breakdown {
    if (_value.used_breakdown == null) {
      return null;
    }

    return $BreakDownItemCopyWith<$Res>(_value.used_breakdown!, (value) {
      return _then(_value.copyWith(used_breakdown: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $BreakDownItemCopyWith<$Res>? get pending_breakdown {
    if (_value.pending_breakdown == null) {
      return null;
    }

    return $BreakDownItemCopyWith<$Res>(_value.pending_breakdown!, (value) {
      return _then(_value.copyWith(pending_breakdown: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $BreakDownItemCopyWith<$Res>? get remaining_breakdown {
    if (_value.remaining_breakdown == null) {
      return null;
    }

    return $BreakDownItemCopyWith<$Res>(_value.remaining_breakdown!, (value) {
      return _then(_value.copyWith(remaining_breakdown: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BalanceItemImplCopyWith<$Res>
    implements $BalanceItemCopyWith<$Res> {
  factory _$$BalanceItemImplCopyWith(
          _$BalanceItemImpl value, $Res Function(_$BalanceItemImpl) then) =
      __$$BalanceItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int user_id,
      int leave_type_id,
      int year,
      String created_at,
      String updated_at,
      LeaveTypeItem leave_type,
      BreakDownItem? allocated_breakdown,
      BreakDownItem? used_breakdown,
      BreakDownItem? pending_breakdown,
      BreakDownItem? remaining_breakdown});

  @override
  $LeaveTypeItemCopyWith<$Res> get leave_type;
  @override
  $BreakDownItemCopyWith<$Res>? get allocated_breakdown;
  @override
  $BreakDownItemCopyWith<$Res>? get used_breakdown;
  @override
  $BreakDownItemCopyWith<$Res>? get pending_breakdown;
  @override
  $BreakDownItemCopyWith<$Res>? get remaining_breakdown;
}

/// @nodoc
class __$$BalanceItemImplCopyWithImpl<$Res>
    extends _$BalanceItemCopyWithImpl<$Res, _$BalanceItemImpl>
    implements _$$BalanceItemImplCopyWith<$Res> {
  __$$BalanceItemImplCopyWithImpl(
      _$BalanceItemImpl _value, $Res Function(_$BalanceItemImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user_id = null,
    Object? leave_type_id = null,
    Object? year = null,
    Object? created_at = null,
    Object? updated_at = null,
    Object? leave_type = null,
    Object? allocated_breakdown = freezed,
    Object? used_breakdown = freezed,
    Object? pending_breakdown = freezed,
    Object? remaining_breakdown = freezed,
  }) {
    return _then(_$BalanceItemImpl(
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
      year: null == year
          ? _value.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
      updated_at: null == updated_at
          ? _value.updated_at
          : updated_at // ignore: cast_nullable_to_non_nullable
              as String,
      leave_type: null == leave_type
          ? _value.leave_type
          : leave_type // ignore: cast_nullable_to_non_nullable
              as LeaveTypeItem,
      allocated_breakdown: freezed == allocated_breakdown
          ? _value.allocated_breakdown
          : allocated_breakdown // ignore: cast_nullable_to_non_nullable
              as BreakDownItem?,
      used_breakdown: freezed == used_breakdown
          ? _value.used_breakdown
          : used_breakdown // ignore: cast_nullable_to_non_nullable
              as BreakDownItem?,
      pending_breakdown: freezed == pending_breakdown
          ? _value.pending_breakdown
          : pending_breakdown // ignore: cast_nullable_to_non_nullable
              as BreakDownItem?,
      remaining_breakdown: freezed == remaining_breakdown
          ? _value.remaining_breakdown
          : remaining_breakdown // ignore: cast_nullable_to_non_nullable
              as BreakDownItem?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$BalanceItemImpl extends _BalanceItem {
  const _$BalanceItemImpl(
      {required this.id,
      required this.user_id,
      required this.leave_type_id,
      required this.year,
      required this.created_at,
      required this.updated_at,
      required this.leave_type,
      required this.allocated_breakdown,
      required this.used_breakdown,
      required this.pending_breakdown,
      required this.remaining_breakdown})
      : super._();

  factory _$BalanceItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$BalanceItemImplFromJson(json);

  @override
  final int id;
  @override
  final int user_id;
  @override
  final int leave_type_id;
  @override
  final int year;
  @override
  final String created_at;
  @override
  final String updated_at;
  @override
  final LeaveTypeItem leave_type;
  @override
  final BreakDownItem? allocated_breakdown;
  @override
  final BreakDownItem? used_breakdown;
  @override
  final BreakDownItem? pending_breakdown;
  @override
  final BreakDownItem? remaining_breakdown;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BalanceItemImplCopyWith<_$BalanceItemImpl> get copyWith =>
      __$$BalanceItemImplCopyWithImpl<_$BalanceItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BalanceItemImplToJson(
      this,
    );
  }
}

abstract class _BalanceItem extends BalanceItem {
  const factory _BalanceItem(
      {required final int id,
      required final int user_id,
      required final int leave_type_id,
      required final int year,
      required final String created_at,
      required final String updated_at,
      required final LeaveTypeItem leave_type,
      required final BreakDownItem? allocated_breakdown,
      required final BreakDownItem? used_breakdown,
      required final BreakDownItem? pending_breakdown,
      required final BreakDownItem? remaining_breakdown}) = _$BalanceItemImpl;
  const _BalanceItem._() : super._();

  factory _BalanceItem.fromJson(Map<String, dynamic> json) =
      _$BalanceItemImpl.fromJson;

  @override
  int get id;
  @override
  int get user_id;
  @override
  int get leave_type_id;
  @override
  int get year;
  @override
  String get created_at;
  @override
  String get updated_at;
  @override
  LeaveTypeItem get leave_type;
  @override
  BreakDownItem? get allocated_breakdown;
  @override
  BreakDownItem? get used_breakdown;
  @override
  BreakDownItem? get pending_breakdown;
  @override
  BreakDownItem? get remaining_breakdown;
  @override
  @JsonKey(ignore: true)
  _$$BalanceItemImplCopyWith<_$BalanceItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BreakDownItem _$BreakDownItemFromJson(Map<String, dynamic> json) {
  return _BreakDownItem.fromJson(json);
}

/// @nodoc
mixin _$BreakDownItem {
  int get days => throw _privateConstructorUsedError;
  int get hours => throw _privateConstructorUsedError;
  int get total_hours => throw _privateConstructorUsedError;
  String? get label => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BreakDownItemCopyWith<BreakDownItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BreakDownItemCopyWith<$Res> {
  factory $BreakDownItemCopyWith(
          BreakDownItem value, $Res Function(BreakDownItem) then) =
      _$BreakDownItemCopyWithImpl<$Res, BreakDownItem>;
  @useResult
  $Res call({int days, int hours, int total_hours, String? label});
}

/// @nodoc
class _$BreakDownItemCopyWithImpl<$Res, $Val extends BreakDownItem>
    implements $BreakDownItemCopyWith<$Res> {
  _$BreakDownItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? days = null,
    Object? hours = null,
    Object? total_hours = null,
    Object? label = freezed,
  }) {
    return _then(_value.copyWith(
      days: null == days
          ? _value.days
          : days // ignore: cast_nullable_to_non_nullable
              as int,
      hours: null == hours
          ? _value.hours
          : hours // ignore: cast_nullable_to_non_nullable
              as int,
      total_hours: null == total_hours
          ? _value.total_hours
          : total_hours // ignore: cast_nullable_to_non_nullable
              as int,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BreakDownItemImplCopyWith<$Res>
    implements $BreakDownItemCopyWith<$Res> {
  factory _$$BreakDownItemImplCopyWith(
          _$BreakDownItemImpl value, $Res Function(_$BreakDownItemImpl) then) =
      __$$BreakDownItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int days, int hours, int total_hours, String? label});
}

/// @nodoc
class __$$BreakDownItemImplCopyWithImpl<$Res>
    extends _$BreakDownItemCopyWithImpl<$Res, _$BreakDownItemImpl>
    implements _$$BreakDownItemImplCopyWith<$Res> {
  __$$BreakDownItemImplCopyWithImpl(
      _$BreakDownItemImpl _value, $Res Function(_$BreakDownItemImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? days = null,
    Object? hours = null,
    Object? total_hours = null,
    Object? label = freezed,
  }) {
    return _then(_$BreakDownItemImpl(
      days: null == days
          ? _value.days
          : days // ignore: cast_nullable_to_non_nullable
              as int,
      hours: null == hours
          ? _value.hours
          : hours // ignore: cast_nullable_to_non_nullable
              as int,
      total_hours: null == total_hours
          ? _value.total_hours
          : total_hours // ignore: cast_nullable_to_non_nullable
              as int,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$BreakDownItemImpl extends _BreakDownItem {
  const _$BreakDownItemImpl(
      {required this.days,
      required this.hours,
      required this.total_hours,
      required this.label})
      : super._();

  factory _$BreakDownItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$BreakDownItemImplFromJson(json);

  @override
  final int days;
  @override
  final int hours;
  @override
  final int total_hours;
  @override
  final String? label;

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BreakDownItemImplCopyWith<_$BreakDownItemImpl> get copyWith =>
      __$$BreakDownItemImplCopyWithImpl<_$BreakDownItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BreakDownItemImplToJson(
      this,
    );
  }
}

abstract class _BreakDownItem extends BreakDownItem {
  const factory _BreakDownItem(
      {required final int days,
      required final int hours,
      required final int total_hours,
      required final String? label}) = _$BreakDownItemImpl;
  const _BreakDownItem._() : super._();

  factory _BreakDownItem.fromJson(Map<String, dynamic> json) =
      _$BreakDownItemImpl.fromJson;

  @override
  int get days;
  @override
  int get hours;
  @override
  int get total_hours;
  @override
  String? get label;
  @override
  @JsonKey(ignore: true)
  _$$BreakDownItemImplCopyWith<_$BreakDownItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

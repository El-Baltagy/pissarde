// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_in_today_status_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CheckInTodayStatusResImpl _$$CheckInTodayStatusResImplFromJson(
        Map<String, dynamic> json) =>
    _$CheckInTodayStatusResImpl(
      date: json['date'] as String,
      has_checked_in: json['has_checked_in'] as bool,
      is_open: json['is_open'] as bool,
      active_attendance: json['active_attendance'] == null
          ? null
          : Activeattendance.fromJson(
              json['active_attendance'] as Map<String, dynamic>),
      shift: json['shift'] == null
          ? null
          : Shift.fromJson(json['shift'] as Map<String, dynamic>),
      branch: json['branch'] == null
          ? null
          : Branch.fromJson(json['branch'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$CheckInTodayStatusResImplToJson(
        _$CheckInTodayStatusResImpl instance) =>
    <String, dynamic>{
      'date': instance.date,
      'has_checked_in': instance.has_checked_in,
      'is_open': instance.is_open,
      'active_attendance': instance.active_attendance?.toJson(),
      'shift': instance.shift?.toJson(),
      'branch': instance.branch?.toJson(),
    };

_$ActiveattendanceImpl _$$ActiveattendanceImplFromJson(
        Map<String, dynamic> json) =>
    _$ActiveattendanceImpl(
      id: (json['id'] as num).toInt(),
      check_in_at: json['check_in_at'] as String?,
      check_out_at: json['check_out_at'] as String?,
      check_in_method: json['check_in_method'] == null
          ? null
          : Checkinmethod.fromJson(
              json['check_in_method'] as Map<String, dynamic>),
      check_out_method: json['check_out_method'] == null
          ? null
          : Checkoutmethod.fromJson(
              json['check_out_method'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ActiveattendanceImplToJson(
        _$ActiveattendanceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'check_in_at': instance.check_in_at,
      'check_out_at': instance.check_out_at,
      'check_in_method': instance.check_in_method?.toJson(),
      'check_out_method': instance.check_out_method?.toJson(),
    };

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      employee_code: json['employee_code'] as String,
    );

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'employee_code': instance.employee_code,
    };

_$BranchImpl _$$BranchImplFromJson(Map<String, dynamic> json) => _$BranchImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      code: json['code'] as String,
    );

Map<String, dynamic> _$$BranchImplToJson(_$BranchImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
    };

_$ShiftImpl _$$ShiftImplFromJson(Map<String, dynamic> json) => _$ShiftImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$$ShiftImplToJson(_$ShiftImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

_$StatusImpl _$$StatusImplFromJson(Map<String, dynamic> json) => _$StatusImpl(
      value: json['value'] as String,
      label: json['label'] as String,
    );

Map<String, dynamic> _$$StatusImplToJson(_$StatusImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'label': instance.label,
    };

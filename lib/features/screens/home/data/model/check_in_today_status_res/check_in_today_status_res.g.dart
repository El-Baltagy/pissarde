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
      branch: json['branch'] == null
          ? null
          : Branch.fromJson(json['branch'] as Map<String, dynamic>),
      shift: json['shift'] == null
          ? null
          : Shift.fromJson(json['shift'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$CheckInTodayStatusResImplToJson(
        _$CheckInTodayStatusResImpl instance) =>
    <String, dynamic>{
      'date': instance.date,
      'has_checked_in': instance.has_checked_in,
      'is_open': instance.is_open,
      'active_attendance': instance.active_attendance?.toJson(),
      'branch': instance.branch?.toJson(),
      'shift': instance.shift?.toJson(),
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

_$BranchImpl _$$BranchImplFromJson(Map<String, dynamic> json) => _$BranchImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      code: json['code'] as String,
      address: json['address'] as String?,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      geofence_radius_meters: (json['geofence_radius_meters'] as num).toInt(),
      qr_secret: json['qr_secret'] as String,
      qr_token: json['qr_token'] as String,
      qr_generated_at: json['qr_generated_at'] as String,
      is_active: json['is_active'] as bool,
      deleted_at: json['deleted_at'],
      created_at: json['created_at'] as String,
      updated_at: json['updated_at'] as String,
    );

Map<String, dynamic> _$$BranchImplToJson(_$BranchImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'address': instance.address,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'geofence_radius_meters': instance.geofence_radius_meters,
      'qr_secret': instance.qr_secret,
      'qr_token': instance.qr_token,
      'qr_generated_at': instance.qr_generated_at,
      'is_active': instance.is_active,
      'deleted_at': instance.deleted_at,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
    };

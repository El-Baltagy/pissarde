// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leaves_record_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LeavesRecordResImpl _$$LeavesRecordResImplFromJson(
        Map<String, dynamic> json) =>
    _$LeavesRecordResImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => LeavesRecordItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      last_page: (json['last_page'] as num).toInt(),
      current_page: (json['current_page'] as num).toInt(),
      total: (json['total'] as num).toInt(),
    );

Map<String, dynamic> _$$LeavesRecordResImplToJson(
        _$LeavesRecordResImpl instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
      'last_page': instance.last_page,
      'current_page': instance.current_page,
      'total': instance.total,
    };

_$LeavesRecordItemImpl _$$LeavesRecordItemImplFromJson(
        Map<String, dynamic> json) =>
    _$LeavesRecordItemImpl(
      id: (json['id'] as num).toInt(),
      user_id: (json['user_id'] as num).toInt(),
      leave_type_id: (json['leave_type_id'] as num).toInt(),
      start_date: json['start_date'] as String?,
      end_date: json['end_date'] as String?,
      total_days: (json['total_days'] as num?)?.toInt(),
      hours: (json['hours'] as num?)?.toInt(),
      reason: json['reason'] as String?,
      emergency_phone: (json['emergency_phone'] as num?)?.toInt(),
      attachment_path: json['attachment_path'] as String?,
      status: json['status'] as String,
      review_notes: json['review_notes'] as String?,
      attachment_url: json['attachment_url'] as String?,
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      leave_type: json['leave_type'] == null
          ? null
          : Leavetype.fromJson(json['leave_type'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$LeavesRecordItemImplToJson(
        _$LeavesRecordItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.user_id,
      'leave_type_id': instance.leave_type_id,
      'start_date': instance.start_date,
      'end_date': instance.end_date,
      'total_days': instance.total_days,
      'hours': instance.hours,
      'reason': instance.reason,
      'emergency_phone': instance.emergency_phone,
      'attachment_path': instance.attachment_path,
      'status': instance.status,
      'review_notes': instance.review_notes,
      'attachment_url': instance.attachment_url,
      'user': instance.user.toJson(),
      'leave_type': instance.leave_type?.toJson(),
    };

_$LeavetypeImpl _$$LeavetypeImplFromJson(Map<String, dynamic> json) =>
    _$LeavetypeImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      name_ar: json['name_ar'] as String,
      name_en: json['name_en'] as String,
      name_tr: json['name_tr'] as String,
      code: json['code'] as String,
      default_days_per_year: (json['default_days_per_year'] as num).toInt(),
      default_days_over_5_years:
          (json['default_days_over_5_years'] as num).toInt(),
      requires_attachment: json['requires_attachment'] as bool,
      is_paid: json['is_paid'] as bool,
      is_active: json['is_active'] as bool,
      description: json['description'] as String,
    );

Map<String, dynamic> _$$LeavetypeImplToJson(_$LeavetypeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'name_ar': instance.name_ar,
      'name_en': instance.name_en,
      'name_tr': instance.name_tr,
      'code': instance.code,
      'default_days_per_year': instance.default_days_per_year,
      'default_days_over_5_years': instance.default_days_over_5_years,
      'requires_attachment': instance.requires_attachment,
      'is_paid': instance.is_paid,
      'is_active': instance.is_active,
      'description': instance.description,
    };
